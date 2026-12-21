/* simplexc_cli.cc - Windows compiler CLI: .si -> COFF objects -> blob.
 *
 * Wiring only: frontend/ builds the AST, sema/ the HIR, codegen/ the COFF objects,
 * assemble/ the blob. The source -> frontend glue lives in
 * codegen/module_build.{hh,cc} and is shared with the product shell.
 *
 * Usage:
 *   simplexc-cli --src <file.si> [--out <blob>] [--ir-out <ll>] [--obj-out <coff>]
 *                [--objs-dir build/mingw/objs] [--entry 0xXXXX] [--verbose]
 * Exit codes: 0 ok; 1 compile/assemble failure (incl. unsupported); 2 unreadable
 * file or bad arguments.
 */
#include <windows.h>

#include <bcrypt.h>

#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

#include "assemble/coff.hh"
#include "codegen/codegen.hh"
#include "codegen/module_build.hh"
#include "codegen/module_source.hh"
#include "config.hh" /* process config: single entry for opt.ini + env */
#include "frontend/frontend.hh"
#include "frontend/parser.hh"
#include "opt/pass_manager.hh"
#include "paths.hh" /* tc::config::dump_dir (for --dump-post) */
#include "sema/analyze.hh"
#include "tools/common/json.hh"

namespace diag = simplexc::diag;

namespace sx = simplexc;
namespace cg = simplexc::codegen;
namespace lw = simplexc::lower;
namespace sm = simplexc::sema;
namespace ps = simplexc::opt;

namespace {

// External symbols.
/* Uses the assembler's tc::ExternResolver: normalization, table lookups and
 * verbose logging stay there. The CLI keeps no symbol table of its own. */

// Source to frontend glue.
/* OwnedModule + build_module live in codegen/module_build.{hh,cc} and are shared
   with the product shell; this file only wires them up. */

bool read_file(const char *path, std::vector<uint8_t> &out) {
  FILE *f = std::fopen(path, "rb");
  if (!f)
    return false;
  std::fseek(f, 0, SEEK_END);
  const long n = std::ftell(f);
  std::fseek(f, 0, SEEK_SET);
  if (n < 0) {
    std::fclose(f);
    return false;
  }
  out.resize(static_cast<size_t>(n));
  const size_t got = out.empty() ? 0 : std::fread(out.data(), 1, out.size(), f);
  std::fclose(f);
  return got == out.size();
}

bool write_file(const std::string &path, const void *data, size_t n) {
  FILE *f = std::fopen(path.c_str(), "wb");
  if (!f)
    return false;
  const size_t put = n == 0 ? 0 : std::fwrite(data, 1, n, f);
  std::fclose(f);
  return put == n;
}

std::string sha256_hex(const std::vector<uint8_t> &data) {
  /* Blob sha256 (the --offsets-out artifact fingerprint): whole file including the
     8-byte header, the same value as the hook manifest's out_sha256. A mismatch
     means the analyzed and the executed blob silently diverge. */
  if (data.size() > 0xFFFFFFFFull)
    return std::string();
  BCRYPT_ALG_HANDLE alg = nullptr;
  if (BCryptOpenAlgorithmProvider(&alg, BCRYPT_SHA256_ALGORITHM, nullptr, 0) <
      0)
    return std::string();
  BCRYPT_HASH_HANDLE hash = nullptr;
  uint8_t digest[32];
  bool ok = BCryptCreateHash(alg, &hash, nullptr, 0, nullptr, 0, 0) >= 0 &&
            BCryptHashData(hash, const_cast<PUCHAR>(data.data()),
                           static_cast<ULONG>(data.size()), 0) >= 0 &&
            BCryptFinishHash(hash, digest, sizeof digest, 0) >= 0;
  if (hash != nullptr)
    BCryptDestroyHash(hash);
  BCryptCloseAlgorithmProvider(alg, 0);
  if (!ok)
    return std::string();
  static const char *kHex = "0123456789abcdef";
  std::string hex;
  hex.reserve(64);
  for (uint8_t b : digest) {
    hex.push_back(kHex[b >> 4]);
    hex.push_back(kHex[b & 0x0F]);
  }
  return hex;
}

// Element table (el.tsv).
/* An element is a comment line plus the code it introduces. The line looks like
   `// <num> com_<name> <width> <big> [word]`, but the field count varies (`LATE`,
   trailing `BANK`/`Input`/`Output`, ids may be 0 or negative), so fields are
   picked leniently: type = first `com_\w+` token, id = nearest integer before it,
   width = nearest integer after it, tail = nearest integer after width (kept as
   text). Missing any of them means it is not an element comment. */
struct ElementSegment {
  std::string id, type, width, tail;
  int line_lo = 0; /* 1-based, inclusive */
  int line_hi = 0; /* 1-based, exclusive */
};

bool is_integer_token(std::string_view t) {
  if (t.empty())
    return false;
  if (t[0] == '-' || t[0] == '+')
    t.remove_prefix(1);
  if (t.empty())
    return false;
  return t.find_first_not_of("0123456789") == std::string_view::npos;
}

bool is_com_token(std::string_view t) {
  if (t.rfind("com_", 0) != 0 || t.size() == 4)
    return false;
  return t.find_first_not_of(
             "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_",
             4) == std::string_view::npos;
}

std::string_view trim_left(std::string_view s) {
  const std::size_t i = s.find_first_not_of(" \t\r\n");
  return i == std::string_view::npos ? std::string_view() : s.substr(i);
}

std::vector<std::string_view> split_tokens(std::string_view s) {
  std::vector<std::string_view> out;
  std::size_t i = 0;
  while (i < s.size()) {
    while (i < s.size() && (s[i] == ' ' || s[i] == '\t'))
      ++i;
    const std::size_t b = i;
    while (i < s.size() && s[i] != ' ' && s[i] != '\t')
      ++i;
    if (i > b)
      out.push_back(s.substr(b, i - b));
  }
  return out;
}

/* Only a full-line `//` comment counts (a trailing comment does not): it bounds an
   element's line range. */
bool is_comment_line(std::string_view line) {
  const std::string_view t = trim_left(line);
  return t.size() >= 2 && t[0] == '/' && t[1] == '/';
}

/* A column-0 `}` closes a top-level block (def / run_sim). Element code never
   crosses it; without this bound the last element would swallow everything up to
   the next def's comment line. */
bool is_top_block_close(std::string_view line) {
  while (!line.empty() &&
         (line.back() == ' ' || line.back() == '\t' || line.back() == '\r'))
    line.remove_suffix(1);
  return line == "}";
}

bool element_comment(std::string_view line, ElementSegment &out) {
  if (!is_comment_line(line))
    return false;
  const std::vector<std::string_view> toks =
      split_tokens(trim_left(line).substr(2));
  std::size_t type_at = toks.size();
  for (std::size_t k = 0; k < toks.size(); ++k) {
    if (is_com_token(toks[k])) {
      type_at = k;
      break;
    }
  }
  if (type_at == toks.size())
    return false;
  std::size_t id_at = toks.size();
  for (std::size_t k = 0; k < type_at; ++k) {
    if (is_integer_token(toks[k])) {
      id_at = k;
      break;
    }
  }
  std::size_t width_at = toks.size();
  for (std::size_t k = type_at + 1; k < toks.size(); ++k) {
    if (is_integer_token(toks[k])) {
      width_at = k;
      break;
    }
  }
  if (id_at == toks.size() || width_at == toks.size())
    return false;
  out.id = std::string(toks[id_at]);
  out.type = std::string(toks[type_at]);
  out.width = std::string(toks[width_at]);
  out.tail.clear();
  for (std::size_t k = width_at + 1; k < toks.size(); ++k) {
    if (is_integer_token(toks[k])) {
      out.tail = std::string(toks[k]);
      break;
    }
  }
  return true;
}

/* One entry per element comment; range = [its line, next comment / top-level `}` /
   EOF). A code section and its bind section each have a comment, so the same
   (type, id) can appear twice; merging is left to the provider. */
std::vector<ElementSegment> parse_elements(const std::string &text) {
  std::vector<std::string_view> lines;
  for (std::size_t i = 0; i <= text.size();) {
    const std::size_t nl = text.find('\n', i);
    const std::size_t end = nl == std::string::npos ? text.size() : nl;
    std::string_view line(text.data() + i, end - i);
    if (!line.empty() && line.back() == '\r')
      line.remove_suffix(1);
    lines.push_back(line);
    if (nl == std::string::npos)
      break;
    i = nl + 1;
  }
  /* A trailing newline yields a phantom empty line; drop it or line_hi is off by one. */
  if (!lines.empty() && lines.back().empty() && !text.empty() &&
      text.back() == '\n')
    lines.pop_back();

  const int line_count = static_cast<int>(lines.size());
  std::vector<ElementSegment> segs;
  /* next_bnd[L] = first boundary line after L (exclusive), else line_count + 1
     (EOF). A boundary is a comment line or a column-0 `}`. */
  std::vector<int> next_bnd(static_cast<std::size_t>(line_count) + 2,
                            line_count + 1);
  for (int L = line_count; L >= 1; --L) {
    const int after = L + 1;
    const bool bnd =
        after <= line_count &&
        (is_comment_line(lines[static_cast<std::size_t>(after) - 1]) ||
         is_top_block_close(lines[static_cast<std::size_t>(after) - 1]));
    next_bnd[static_cast<std::size_t>(L)] =
        bnd ? after : next_bnd[static_cast<std::size_t>(after)];
  }
  for (int L = 1; L <= line_count; ++L) {
    ElementSegment seg;
    if (!element_comment(lines[static_cast<std::size_t>(L) - 1], seg))
      continue;
    seg.line_lo = L;
    seg.line_hi = next_bnd[static_cast<std::size_t>(L)];
    segs.push_back(std::move(seg));
  }
  return segs;
}

/* Newline count, plus one for a last line without a newline; this is
   sources[].lines in <blob>.offsets. */
int count_source_lines(const std::string &text) {
  int lines = 0;
  for (const char c : text) {
    if (c == '\n')
      ++lines;
  }
  if (!text.empty() && text.back() != '\n')
    ++lines;
  return lines;
}

std::string file_name_of(const std::string &path) {
  const std::size_t cut = path.find_last_of("\\/");
  return cut == std::string::npos ? path : path.substr(cut + 1);
}

/* Ranges are 1-based lines inside the source file, without the stdlib prefix
   offset; which file owns a line number is declared by sources in <blob>.offsets. */
bool write_elements(const std::string &path,
                    const std::vector<ElementSegment> &segs) {
  std::string out = "# el.tsv v1\n";
  for (const ElementSegment &s : segs) {
    out += s.id;
    out += '\t';
    out += s.type;
    out += '\t';
    out += s.width;
    out += '\t';
    out += s.tail;
    out += '\t';
    out += std::to_string(s.line_lo);
    out += '\t';
    out += std::to_string(s.line_hi);
    out += '\n';
  }
  return write_file(path, out.data(), out.size());
}

// Section layout (offsets JSON).
/* One spliced source file. `file` names the owner of line numbers when a spliced
   .debug_line line is split back into (file, line); `role` tells prefix from
   source: the prefix occupies lines 1..line_offset, source lines shift by it. */
struct SourceFile {
  std::string file;
  int lines = 0;
  std::string role; /* "stdlib" | "source" */
  std::string path;
};

/* --offsets-out: what is needed to map an object .text offset to a blob offset -
   the byte-level section layout plus the line-table anchors. It has to be a
   separate file because the line program's base is an ADDR64 -> .text relocation
   (object section VMA is 0) and the assembler drops .debug*: the only way back is
   to know where this object's .text sits in the blob. */
bool write_offsets(const std::string &path, const std::vector<uint8_t> &blob,
                   const std::vector<std::string> &obj_names,
                   const tc::AsmResult &r, uint64_t entry,
                   const std::vector<SourceFile> &sources, int line_offset,
                   std::string *err) {
  const std::string sha = sha256_hex(blob);
  if (sha.empty()) {
    *err = "cannot compute blob sha256 (BCrypt failed)";
    return false;
  }
  /* Accepts one .text section per object with debug lines. Expanding anchors per
     relocation is not implemented, so fail rather than silently take the first
     section and skew downstream offsets. */
  sx::Json debug_lines = sx::Json::array();
  for (const uint32_t obj_index : r.debug_line_objs) {
    sx::Json anchors = sx::Json::array();
    for (const tc::AsmResult::SectionPlacement &s : r.sections) {
      if (s.obj != obj_index || s.cls != "text")
        continue;
      sx::Json a = sx::Json::object();
      a.set("text_sec", sx::Json::integer(static_cast<long long>(s.sec)));
      a.set("blob_off", sx::Json::integer(static_cast<long long>(s.blob_off)));
      anchors.push(a);
    }
    if (anchors.size() != 1) {
      *err = "object " + std::to_string(obj_index) + " has " +
             std::to_string(anchors.size()) +
             " .text sections (first version supports 1)";
      return false;
    }
    sx::Json d = sx::Json::object();
    d.set("obj", sx::Json::integer(static_cast<long long>(obj_index)));
    d.set("obj_path",
          sx::Json::string(obj_index < obj_names.size() ? obj_names[obj_index]
                                                        : std::string()));
    d.set("anchors", std::move(anchors));
    debug_lines.push(std::move(d));
  }

  sx::Json sections = sx::Json::array();
  for (const tc::AsmResult::SectionPlacement &s : r.sections) {
    sx::Json e = sx::Json::object();
    e.set("obj", sx::Json::integer(static_cast<long long>(s.obj)));
    e.set("obj_path",
          sx::Json::string(s.obj < obj_names.size() ? obj_names[s.obj]
                                                    : std::string()));
    e.set("sec", sx::Json::integer(static_cast<long long>(s.sec)));
    e.set("name", sx::Json::string(s.name));
    e.set("class", sx::Json::string(s.cls));
    e.set("blob_off", sx::Json::integer(static_cast<long long>(s.blob_off)));
    e.set("size", sx::Json::integer(static_cast<long long>(s.size)));
    e.set("align", sx::Json::integer(static_cast<long long>(s.align)));
    sections.push(std::move(e));
  }

  sx::Json artifact = sx::Json::object();
  artifact.set("len", sx::Json::integer(static_cast<long long>(blob.size())));
  artifact.set("sha256", sx::Json::string(sha));

  sx::Json sources_json = sx::Json::array();
  for (const SourceFile &s : sources) {
    sx::Json e = sx::Json::object();
    e.set("file", sx::Json::string(s.file));
    e.set("lines", sx::Json::integer(static_cast<long long>(s.lines)));
    e.set("role", sx::Json::string(s.role));
    e.set("path", sx::Json::string(s.path));
    sources_json.push(std::move(e));
  }

  sx::Json root = sx::Json::object();
  root.set("version", sx::Json::integer(1));
  root.set("artifact", std::move(artifact));
  root.set("header_len", sx::Json::integer(8));
  root.set("code_size",
           sx::Json::integer(static_cast<long long>(r.blob.code_size())));
  root.set("entry", sx::Json::integer(static_cast<long long>(entry)));
  root.set("body_end", sx::Json::integer(static_cast<long long>(r.body_end)));
  root.set("stubs_base",
           sx::Json::integer(static_cast<long long>(r.stubs_base)));
  root.set("slots_base",
           sx::Json::integer(static_cast<long long>(r.slots_base)));
  root.set("line_offset",
           sx::Json::integer(static_cast<long long>(line_offset)));
  root.set("sources", std::move(sources_json));
  root.set("sections", std::move(sections));
  root.set("debug_lines", std::move(debug_lines));

  const std::string text = root.dump(2) + "\n";
  return write_file(path, text.data(), text.size());
}

void usage() {
  std::fprintf(stderr,
               "usage: simplexc-cli --src <file.si> [--stdlib "
               "<stdlib_prefix_win.si>] [--out <blob>]\n"
               "                     [--ir-out <ll>] [--ir-opt-out <ll>] "
               "[--obj-out <coff>] [--elements-out <el.tsv>]\n"
               "                     [--offsets-out <json>] [--debug-info] "
               "[--objs-dir build/mingw/objs]\n"
               "                     [--lcm off|on] [--entry 0xXXXX]\n"
               "                     [--dump-post] [--task-id N]\n"
               "                     [--list-unsupported] [--verbose]\n");
}

} // namespace

int main(int argc, char **argv) {
  std::string src, stdlib_path, out_path, ir_path, ir_opt_path, obj_path,
      elements_path, offsets_path;
  std::string
      lcm_mode; /* off / on; empty = env TC_OPT_LCM, else on */
  /* This CLI only serves the mingw preset, so the path is literal. */
  std::string objs_dir = "build/mingw/objs";
  bool list_unsupported = false, verbose = false, timing = false,
       debug_info = false, dump_post = false;
  uint64_t entry_override = 0;
  bool has_entry_override = false;
  long long task_id = 0;

  for (int i = 1; i < argc; ++i) {
    const std::string a = argv[i];
    auto need = [&](const char *what) -> const char * {
      if (i + 1 >= argc) {
        std::fprintf(stderr, "%s: missing argument\n", what);
        return nullptr;
      }
      return argv[++i];
    };
    if (a == "--src") {
      const char *p = need("--src");
      if (!p)
        return 2;
      src = p;
    } else if (a == "--out") {
      const char *p = need("--out");
      if (!p)
        return 2;
      out_path = p;
    } else if (a == "--ir-out") {
      const char *p = need("--ir-out");
      if (!p)
        return 2;
      ir_path = p;
    } else if (a == "--ir-opt-out") {
      /* Post-O2 IR: shows whether promotion took effect (--ir-out is taken before
         inlining). */
      const char *p = need("--ir-opt-out");
      if (!p)
        return 2;
      ir_opt_path = p;
    } else if (a == "--obj-out") {
      const char *p = need("--obj-out");
      if (!p)
        return 2;
      obj_path = p;
    } else if (a == "--debug-info") {
      debug_info = true;
    } else if (a == "--stdlib") {
      const char *p = need("--stdlib");
      if (!p)
        return 2;
      stdlib_path = p;
    } else if (a == "--elements-out") {
      const char *p = need("--elements-out");
      if (!p)
        return 2;
      elements_path = p;
    } else if (a == "--offsets-out") {
      const char *p = need("--offsets-out");
      if (!p)
        return 2;
      offsets_path = p;
    } else if (a == "--objs-dir") {
      const char *p = need("--objs-dir");
      if (!p)
        return 2;
      objs_dir = p;
    } else if (a == "--lcm") {
      const char *p = need("--lcm");
      if (!p)
        return 2;
      lcm_mode = p;
    } else if (a == "--dump-post") {
      dump_post = true;
    } else if (a == "--task-id") {
      const char *p = need("--task-id");
      if (!p)
        return 2;
      task_id = std::strtoll(p, nullptr, 10);
    } else if (a == "--entry") {
      const char *p = need("--entry");
      if (!p)
        return 2;
      entry_override = std::strtoull(p, nullptr, 0);
      has_entry_override = true;
    } else if (a == "--list-unsupported") {
      list_unsupported = true;
    } else if (a == "--verbose") {
      verbose = true;
    } else if (a == "--timing") {
      timing = true;
    } else if (a == "-h" || a == "--help") {
      usage();
      return 0;
    } else {
      std::fprintf(stderr, "unknown argument: %s\n", a.c_str());
      usage();
      return 2;
    }
  }
  if (src.empty()) {
    usage();
    return 2;
  }
  /* --offsets-out needs the blob for its fingerprint and layout; report the missing
     --out up front, before compiling. */
  if (!offsets_path.empty() && out_path.empty()) {
    std::fprintf(stderr,
                 "--offsets-out requires --out (sha256 and section layout come "
                 "from the full blob)\n");
    return 2;
  }
  /* --list-unsupported is kept for old callers: sema throws diag::CompileError on
     the first unsupported construct, so there is no list to print anymore. */
  if (list_unsupported) {
    std::fprintf(stderr, "[cli] --list-unsupported: sema "
                         "fails at the first unsupported construct (no list "
                         "anymore)\n");
  }

  try {
    using Clock = std::chrono::steady_clock;
    auto t0 = Clock::now();
    /* The element table only needs the raw source (mask_source blanks comments), so
       it can be written before the frontend runs and stays valid on compile failure.
       With --stdlib the prefix shifts source lines by line_offset, but el.tsv keeps
       source-file line numbers; --offsets-out sources says which file owns them. */
    std::string src_text;
    std::string stdlib_text;
    if (!elements_path.empty() || !stdlib_path.empty() ||
        !offsets_path.empty()) {
      if (!lw::read_source_file(src, &src_text)) {
        std::fprintf(stderr, "cannot read %s\n", src.c_str());
        return 2;
      }
    }
    std::string spliced;
    int line_offset = 0;
    if (!stdlib_path.empty()) {
      if (!lw::read_source_file(stdlib_path, &stdlib_text)) {
        std::fprintf(stderr, "cannot read stdlib prefix %s\n",
                     stdlib_path.c_str());
        return 2;
      }
      /* Pass a copy: src_text is still needed for the element table. */
      const lw::SplicedSource sp = lw::splice_prefix(stdlib_text, src_text);
      spliced = sp.text;
      line_offset = sp.line_offset;
      if (verbose) {
        std::fprintf(stderr,
                     "[cli] stdlib %zu B (%d lines) spliced before src "
                     "-> %zu B\n",
                     stdlib_text.size(), line_offset, spliced.size());
      }
    }
    if (!elements_path.empty()) {
      const std::vector<ElementSegment> segs = parse_elements(src_text);
      if (!write_elements(elements_path, segs)) {
        std::fprintf(stderr, "cannot write elements table %s\n",
                     elements_path.c_str());
        return 2;
      }
      if (verbose)
        std::fprintf(stderr, "[cli] elements %zu segments -> %s\n", segs.size(),
                     elements_path.c_str());
    }
    /* Without a prefix use the path entry: the SrcText entry would set src_path to
       <memory> and change error text and .debug_line file names. */
    std::optional<sx::Frontend> fe_storage;
    if (stdlib_path.empty()) {
      fe_storage.emplace(src);
    } else {
      fe_storage.emplace(sx::SrcText{std::move(spliced)});
    }
    const sx::Frontend &fe = *fe_storage;
    if (!fe.decl_errors.empty()) {
      std::string msg;
      for (const std::string &e : fe.decl_errors) {
        if (!msg.empty())
          msg += "; ";
        msg += e;
      }
      throw lw::CompileFail("decl errors: " + msg);
    }

    lw::OwnedModule owned = lw::build_module(fe, src);
    auto t1 = Clock::now();
    if (verbose) {
      std::fprintf(stderr,
                   "[cli] decls=%zu defs=%zu top_vars=%zu enums=%zu "
                   "structs=%zu label=%s\n",
                   fe.decls.size(), owned.ast.defs.size(),
                   owned.ast.top_vars.size(), owned.ast.enums.size(),
                   owned.ast.structs.size(),
                   owned.ast.label ? owned.ast.label->name.c_str() : "(none)");
    }

    sm::ModuleSource ms = cg::module_source_of(owned.ast);
    sm::Hir hir = sm::analyze(ms);
    /* LCM (opt/): CLI flag > config key [opt] lcm (env TC_OPT_LCM / ini via
       config). A CLI usually has no config file and keeps the historical default
       of on, so check whether the key exists first. */
    {
      tc::config::Config &cfg = tc::config::Config::instance();
      bool lcm_on;
      if (!lcm_mode.empty()) {
        lcm_on = !(lcm_mode == "0" || lcm_mode == "off" || lcm_mode == "false");
      } else if (cfg.get_string("opt", "lcm").empty()) {
        lcm_on = true; /* unset = CLI default on */
      } else {
        lcm_on = cfg.get_bool("opt", "lcm");
      }
      /* The switch is read inside the pass from the global config, so set the
         resolved value explicitly (set > env > ini). */
      cfg.set_bool("opt", "lcm", lcm_on);
      if (dump_post)
        cfg.set_bool("opt", "si_dump", true);
      ps::PassContext pctx;
      pctx.task_id = dump_post && task_id == 0 ? 1 : task_id;
      pctx.enable_dump = dump_post;
      if (dump_post)
        pctx.dump_dir = tc::config::dump_dir();
      const ps::HirPassStats pst = ps::PassManager().run(hir, pctx);
      if (verbose) {
        for (const simplexc::diag::PassRun &r : pst.runs) {
          std::string kv;
          for (const auto &p : r.stats.kv) {
            if (!kv.empty())
              kv += " ";
            kv += p.first + "=" + p.second;
          }
          std::fprintf(stderr, "[pass] %s %s\n", r.name.c_str(), kv.c_str());
        }
      }
    }
    cg::CodegenOptions copts;
    copts.debug_info = debug_info;
    copts.source_path = src;
    /* Top-level scalar global mirroring: own key [opt] gsa (env TC_OPT_GSA via
       config). */
    copts.global_ssa = tc::config::Config::instance().get_bool("opt", "gsa");
    cg::Program prog(hir, copts);
    prog.build();
    auto t2 = Clock::now();

    const std::string ir = prog.ir_text();
    if (!ir_path.empty()) {
      if (!write_file(ir_path, ir.data(), ir.size())) {
        std::fprintf(stderr, "cannot write IR file %s\n", ir_path.c_str());
        return 2;
      }
      if (verbose)
        std::fprintf(stderr, "[cli] IR %zu B -> %s\n", ir.size(),
                     ir_path.c_str());
    }
    /* Post-O2 IR: shows whether global mirroring took effect. */
    if (!ir_opt_path.empty()) {
      const std::string ir_opt = prog.ir_text_optimized();
      if (!write_file(ir_opt_path, ir_opt.data(), ir_opt.size())) {
        std::fprintf(stderr, "cannot write IR (O2) file %s\n",
                     ir_opt_path.c_str());
        return 2;
      }
      if (verbose)
        std::fprintf(stderr, "[cli] IR(O2) %zu B -> %s\n", ir_opt.size(),
                     ir_opt_path.c_str());
    }

    cg::CodegenContext cgctx;
    cgctx.task_id = dump_post && task_id == 0 ? 1 : task_id;
    cgctx.dump = true;
    cgctx.dump_dir = tc::config::dump_dir();
    std::vector<diag::PassRun> ir_runs;
    std::vector<uint8_t> obj = prog.emit_object(&cgctx, &ir_runs);
    if (verbose) {
      for (const auto &run : ir_runs) {
        if (run.stats.kv.empty())
          continue;
        std::string kv;
        for (const auto &p : run.stats.kv) {
          if (!kv.empty())
            kv += " ";
          kv += p.first + "=" + p.second;
        }
        std::fprintf(stderr, "[cli] %s %s\n", run.name.c_str(), kv.c_str());
      }
    }
    auto t3 = Clock::now();
    if (!obj_path.empty()) {
      if (!write_file(obj_path, obj.data(), obj.size())) {
        std::fprintf(stderr, "cannot write COFF file %s\n", obj_path.c_str());
        return 2;
      }
      if (verbose)
        std::fprintf(stderr, "[cli] COFF %zu B -> %s\n", obj.size(),
                     obj_path.c_str());
    }
    if (out_path.empty()) {
      if (timing) {
        auto ms = [](Clock::duration d) {
          return std::chrono::duration_cast<std::chrono::milliseconds>(d)
              .count();
        };
        std::fprintf(stderr,
                     "[timing] frontend=%lld ms  lowering=%lld ms  "
                     "llvm(o2+codegen)=%lld ms  total=%lld ms\n",
                     static_cast<long long>(ms(t1 - t0)),
                     static_cast<long long>(ms(t2 - t1)),
                     static_cast<long long>(ms(t3 - t2)),
                     static_cast<long long>(ms(t3 - t0)));
      }
      return 0;
    }

    /* --offsets-out wants the CLI-side obj path (ObjectFile::name is for error
       messages and stays "module"), so keep a parallel name table. */
    std::vector<std::string> obj_names;
    std::vector<tc::ObjectFile> objs;
    obj_names.push_back(obj_path.empty() ? std::string("module.obj")
                                         : obj_path);
    objs.push_back({"module", std::move(obj)});
    for (const char *name : {"entry_shim.o", "rt_min.o"}) {
      const std::string p = objs_dir + "/" + name;
      tc::ObjectFile of;
      of.name = p;
      if (!read_file(p.c_str(), of.bytes)) {
        std::fprintf(
            stderr,
            "cannot read %s (run python tools/compiler/build.py objs first)\n",
            p.c_str());
        return 2;
      }
      obj_names.push_back(p);
      objs.push_back(std::move(of));
    }
    tc::ExternResolver resolver(verbose);
    tc::AsmOptions opt;
    opt.verbose = verbose;
    tc::AsmResult r = tc::assemble(objs, "__tc_entry", resolver, opt);
    if (r.status != tc::AsmStatus::Ok) {
      std::fprintf(stderr, "assemble failed: status=%d %s\n",
                   static_cast<int>(r.status), r.detail.c_str());
      return 1;
    }
    if (!write_file(out_path, r.blob.bytes.data(), r.blob.bytes.size())) {
      std::fprintf(stderr, "cannot write %s\n", out_path.c_str());
      return 2;
    }
    uint64_t entry = has_entry_override ? entry_override : r.blob.entry_off;
    {
      FILE *fe = std::fopen((out_path + ".entry").c_str(), "w");
      if (fe) {
        std::fprintf(fe, "%llX\n", static_cast<unsigned long long>(entry));
        std::fclose(fe);
      }
    }
    {
      FILE *fs = std::fopen((out_path + ".stubs").c_str(), "w");
      if (fs) {
        std::fprintf(fs, "offset\tkind\tsymbol\n");
        for (const tc::StubRef &s : r.stubs) {
          std::fprintf(fs, "%llx\t%s\t%s\n",
                       static_cast<unsigned long long>(s.offset),
                       s.symbol.rfind("__imp_", 0) == 0 ? "slot" : "stub",
                       s.symbol.c_str());
        }
        std::fclose(fs);
      }
    }
    if (!offsets_path.empty()) {
      /* The prefix occupies the first line_offset spliced lines, so lines =
         line_offset: if it does not end with a newline, its last line is shared
         with the first source line. */
      std::vector<SourceFile> sources;
      if (!stdlib_path.empty()) {
        sources.push_back(
            {file_name_of(stdlib_path), line_offset, "stdlib", stdlib_path});
      }
      sources.push_back(
          {file_name_of(src), count_source_lines(src_text), "source", src});
      std::string why;
      if (!write_offsets(offsets_path, r.blob.bytes, obj_names, r, entry,
                         sources, line_offset, &why)) {
        std::fprintf(stderr, "cannot write offsets %s: %s\n",
                     offsets_path.c_str(), why.c_str());
        return 2;
      }
      if (verbose)
        std::fprintf(
            stderr, "[cli] sections %zu, line-table objects %zu -> %s\n",
            r.sections.size(), r.debug_line_objs.size(), offsets_path.c_str());
    }
    std::cout << "blob " << r.blob.bytes.size() << " B (code "
              << r.blob.code_size() << ") -> " << out_path
              << " (entry=" << std::hex << std::uppercase << entry << std::dec
              << ")" << std::endl;
    if (timing) {
      auto t4 = Clock::now();
      auto ms = [](Clock::duration d) {
        return std::chrono::duration_cast<std::chrono::milliseconds>(d).count();
      };
      std::fprintf(
          stderr,
          "[timing] frontend=%lld ms  lowering=%lld ms  "
          "llvm(o2+codegen)=%lld ms  assemble=%lld ms  total=%lld ms\n",
          static_cast<long long>(ms(t1 - t0)),
          static_cast<long long>(ms(t2 - t1)),
          static_cast<long long>(ms(t3 - t2)),
          static_cast<long long>(ms(t4 - t3)),
          static_cast<long long>(ms(t4 - t0)));
    }
    return 0;
  } catch (const lw::Unsupported &e) {
    std::fprintf(stderr, "unsupported: %s @ line %d\n", e.what(), e.line());
    return 1;
  } catch (const diag::CompileError &e) {
    std::fprintf(stderr, "compile failed: %s\n", e.what());
    return 1;
  } catch (const lw::CompileFail &e) {
    std::fprintf(stderr, "compile failed: %s\n", e.what());
    return 1;
  } catch (const sx::ParseError &e) {
    std::fprintf(stderr, "parse error: line %d col %d: %s\n", e.line, e.col,
                 e.msg.c_str());
    return 1;
  } catch (const sx::ReadError &e) {
    std::fprintf(stderr, "cannot read %s: %s\n", src.c_str(), e.msg.c_str());
    return 2;
  } catch (const sx::LexError &e) {
    std::fprintf(stderr, "lex error: line %d col %d: %s\n", e.line, e.col,
                 e.msg.c_str());
    return 1;
  } catch (const std::exception &e) {
    std::fprintf(stderr, "internal error: %s\n", e.what());
    return 1;
  }
}
