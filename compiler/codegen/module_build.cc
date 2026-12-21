/* module_build.cc - declaration table plus parsed defs into `ModuleAst`.
 *
 * The three stages mirror the reference: scan_type handles enum/struct/alias type declarations,
 * parse_top_var cuts the tokens of a top-level var/const declaration and parses them as one
 * statement, and build_module assembles `ModuleAst` from the declaration table.
 */
#include "module_build.hh"

#include <algorithm>
#include <cctype>
#include <cstdio>
#include <sstream>
#include <string>
#include <utility>

#include "../frontend/decls.hh"
#include "../frontend/parser.hh"

namespace simplexc {
namespace lower {
namespace {

/* A declaration may span lines, so the lines are joined into one string first; since joining loses
 * line numbers, seg_begin keeps each physical line's start offset in `text` so a field type error
 * can point at its own line. */
struct JoinedDecl {
  std::string text;
  std::vector<size_t>
      seg_begin; /* segment i = start offset in `text` of physical line `lo + i` */
  int lo = 1;

  int line_of(size_t pos) const {
    int line = lo;
    for (size_t i = 0; i < seg_begin.size() && seg_begin[i] <= pos; ++i) {
      line = lo + static_cast<int>(i);
    }
    return line;
  }
};

JoinedDecl join_lines(const std::vector<std::string> &lines, int lo, int hi) {
  JoinedDecl out;
  out.lo = lo;
  for (int i = lo - 1; i < hi && i < static_cast<int>(lines.size()); ++i) {
    if (i >= 0) {
      if (!out.text.empty())
        out.text += ' ';
      out.seg_begin.push_back(out.text.size());
      out.text += lines[static_cast<size_t>(i)];
    }
  }
  return out;
}

bool is_ident_start(char c) {
  return std::isalpha(static_cast<unsigned char>(c)) != 0 || c == '_';
}
bool is_ident_char(char c) {
  return std::isalnum(static_cast<unsigned char>(c)) != 0 || c == '_';
}

/* Skips whitespace (a type declaration may span several lines). */
size_t skip_ws(const std::string &s, size_t i) {
  while (i < s.size() && std::isspace(static_cast<unsigned char>(s[i])) != 0)
    ++i;
  return i;
}

std::string read_ident(const std::string &s, size_t &i) {
  size_t b = i;
  if (i < s.size() && is_ident_start(s[i])) {
    ++i;
    while (i < s.size() && is_ident_char(s[i]))
      ++i;
  }
  return s.substr(b, i - b);
}

/* Field/member type spelling: `U32` / `@Size` (`TypeSyntax` stores the spelling only). */
std::unique_ptr<TypeSyntax> make_type_ref(const std::string &word, int line) {
  auto t = std::make_unique<TypeSyntax>();
  t->src_line = line;
  if (!word.empty() && word[0] == '@') {
    t->at = true;
    t->name = word.substr(1);
  } else {
    t->name = word;
  }
  return t;
}

/* Type spelling on the right of an alias: `U64` / `@Size` / `Arr[Char]` / `Arr[Arr[U8]]`.
 * Unlike `make_type_ref`, which eats one word, this recurses on `Arr[...]`. */
std::unique_ptr<TypeSyntax> parse_type_spelling(const std::string &s, size_t &i,
                                                int line) {
  i = skip_ws(s, i);
  auto t = std::make_unique<TypeSyntax>();
  t->src_line = line;
  if (i < s.size() && s[i] == '@') {
    t->at = true;
    ++i;
  }
  t->name = read_ident(s, i);
  if (t->name.empty()) {
    throw diag::CompileError{diag::Responsibility::UserSource,
                             diag::Stage::Parse, diag::Span{line},
                             "type alias missing the type on the right: " + s};
  }
  i = skip_ws(s, i);
  if (i < s.size() && s[i] == '[') {
    ++i;
    t->elem = parse_type_spelling(s, i, line);
    i = skip_ws(s, i);
    if (i >= s.size() || s[i] != ']') {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Parse, diag::Span{line},
                               "type alias '[' not closed: " + s};
    }
    ++i;
  }
  return t;
}

/* `type X Enum [A, B, C]` / `type X Struct { f: T, g: U }` / `type X <type spelling>`. */
void scan_type(const std::vector<std::string> &code_lines, const Decl &d,
               OwnedModule &out) {
  const JoinedDecl joined = join_lines(code_lines, d.lo, d.hi);
  const std::string &text = joined.text;
  if (d.note == "alias") {
    size_t i = skip_ws(text, 0);
    read_ident(text, i); /* `type` */
    i = skip_ws(text, i);
    read_ident(text, i); /* the alias name itself */
    AliasDecl a;
    a.name = d.name;
    a.target = out.keep_type(parse_type_spelling(text, i, d.lo));
    i = skip_ws(text, i);
    if (i < text.size()) {
      throw diag::CompileError{
          diag::Responsibility::UserSource, diag::Stage::Parse,
          diag::Span{d.lo},
          "type alias " + d.name +
              " has trailing content after the right side: " + text.substr(i)};
    }
    out.ast.aliases.push_back(a);
    return;
  }
  if (d.note == "Enum") {
    const size_t lb = text.find("Enum");
    const size_t l =
        lb == std::string::npos ? std::string::npos : text.find('[', lb);
    const size_t r = text.rfind(']');
    if (l == std::string::npos || r == std::string::npos || r < l) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Parse, diag::Span{d.lo},
                               "unreadable enum decl: " + text};
    }
    EnumDecl e;
    e.name = d.name;
    std::stringstream ss(text.substr(l + 1, r - l - 1));
    std::string item;
    while (std::getline(ss, item, ',')) {
      size_t i = skip_ws(item, 0);
      std::string mem = read_ident(item, i);
      if (!mem.empty())
        e.members.push_back(mem);
    }
    out.ast.enums.push_back(std::move(e));
    return;
  }
  if (d.note == "Struct") {
    const size_t l = text.find('{');
    const size_t r = text.rfind('}');
    if (l == std::string::npos || r == std::string::npos || r < l) {
      throw diag::CompileError{diag::Responsibility::UserSource,
                               diag::Stage::Parse, diag::Span{d.lo},
                               "unreadable struct decl: " + text};
    }
    StructDecl s;
    s.name = d.name;
    const std::string body = text.substr(l + 1, r - l - 1);
    size_t pos = 0;
    while (pos < body.size()) {
      size_t comma = body.find(',', pos);
      const std::string part = body.substr(
          pos, comma == std::string::npos ? std::string::npos : comma - pos);
      size_t i = skip_ws(part, 0);
      std::string fname = read_ident(part, i);
      /* Empty fragments (trailing comma, blanks) are skipped, but a field with a name and no type
       * must fail: silently dropping it would change the layout. */
      if (!fname.empty()) {
        const size_t after_name = skip_ws(part, i);
        if (after_name >= part.size() || part[after_name] != ':') {
          throw diag::CompileError{
              diag::Responsibility::UserSource, diag::Stage::Parse,
              diag::Span{joined.line_of(l + 1 + pos + i)},
              "struct " + d.name + " field '" + fname +
                  "' missing type (write 'name: type'): " + part};
        }
        const bool at =
            after_name + 1 < part.size() && part[after_name + 1] == '@';
        i = skip_ws(part, after_name + 1);
        size_t j = i;
        if (j < part.size() && part[j] == '@')
          ++j;
        std::string tname = read_ident(part, j);
        if (tname.empty()) {
          throw diag::CompileError{
              diag::Responsibility::UserSource, diag::Stage::Parse,
              diag::Span{joined.line_of(l + 1 + pos + after_name)},
              "struct " + d.name + " field '" + fname +
                  "' has an empty type name: " + part};
        }
        s.fields.emplace_back(fname, out.keep_type(make_type_ref(
                                         at ? "@" + tname : tname,
                                         joined.line_of(l + 1 + pos + j))));
      }
      if (comma == std::string::npos)
        break;
      pos = comma + 1;
    }
    out.ast.structs.push_back(std::move(s));
    return;
  }
  throw diag::CompileError{diag::Responsibility::Unimplemented,
                           diag::Stage::Parse, diag::Span{d.lo},
                           "unexpected type decl form (" + d.note + ")"};
}

/* Top-level var/const: cuts the tokens on the declaration's lines and parses them as one statement
   instead of adding a second declaration parser. */
std::unique_ptr<VarDeclStmt> parse_top_var(const Frontend &fe, const Decl &d) {
  std::vector<Tok> toks;
  for (const Tok &t : fe.toks) {
    if (t.line >= d.lo && t.line <= d.hi)
      toks.push_back(t);
  }
  Tok eof;
  eof.kind = "eof";
  eof.line = d.hi;
  eof.col = 1;
  eof.gap = true;
  toks.push_back(eof);
  Parser p(std::move(toks), fe.type_names);
  std::unique_ptr<Stmt> st = p.parse_statement();
  auto *vd = as<VarDeclStmt>(st.get());
  if (vd == nullptr) {
    throw diag::CompileError{
        diag::Responsibility::UserSource, diag::Stage::Parse, diag::Span{d.lo},
        "top-level " + d.kind + " is not a var/const decl"};
  }
  return std::unique_ptr<VarDeclStmt>(static_cast<VarDeclStmt *>(st.release()));
}

/* Copies `ParsedDef::notes` into `OwnedModule::notes` with source coordinates. Both branches (def
 * and program-root label) must call it: the parser writes notes on both paths, and collecting only
 * on the def path would silently drop notes from the program root. */
void take_notes(OwnedModule &out, const Decl &d, const ParsedDef &pd) {
  for (const std::string &note : pd.notes) {
    out.notes.push_back(d.kind + " '" + d.name + " ln" + std::to_string(d.lo) +
                        ": " + note);
  }
}

/* Head line of `dot <name>($recv: T, ...) R { ... }`.
 * Declaration scanning does not know this head, so the whole declaration is skipped as a braced
 * body: it never enters the declaration table and never reports unsupported, because the scan only
 * records that at depth 0 and the trailing `{` already raised the depth. Method units are recovered
 * here, at top level only (a matching line inside a body is not a declaration). */
bool match_dot_head(const std::string &code, std::string &name) {
  size_t i = 0;
  while (i < code.size() && (code[i] == ' ' || code[i] == '\t'))
    ++i;
  if (code.compare(i, 3, "dot") != 0)
    return false;
  i += 3;
  if (i < code.size() && (is_ident_char(code[i]) || code[i] == '$'))
    return false;
  const size_t after_kw = i;
  i = skip_ws(code, i);
  if (i == after_kw)
    return false; /* whitespace must follow `dot` */
  name = read_ident(code, i);
  if (name.empty())
    return false;
  i = skip_ws(code, i);
  return i < code.size() && code[i] == '(';
}

/* Position of one top-level `dot` unit in the source (head line, closing line, method name). */
struct DotHead {
  int lo = 0;
  int hi = 0;
  std::string name;
};

/* Top-level `dot` heads in source order. `hi` comes from brace balancing: the line where the `{`
 * opened on the head line closes back to depth 0. */
std::vector<DotHead> dot_heads(const std::vector<std::string> &code_lines) {
  std::vector<DotHead> out;
  int depth = 0;
  for (size_t i = 0; i < code_lines.size(); ++i) {
    const std::string &code = code_lines[i];
    std::string name;
    if (depth == 0 && match_dot_head(code, name)) {
      /* Balancing starts at the head line itself: it is the line that pushes depth from 0 to 1. */
      int inner = 0;
      int hi = static_cast<int>(i) + 1;
      for (size_t j = i; j < code_lines.size(); ++j) {
        for (char c : code_lines[j]) {
          if (c == '{') {
            ++inner;
          } else if (c == '}' && inner > 0) {
            --inner;
          }
        }
        if (inner == 0) {
          hi = static_cast<int>(j) + 1;
          break;
        }
      }
      out.push_back(DotHead{static_cast<int>(i) + 1, hi, name});
    }
    for (char c : code) {
      if (c == '{') {
        ++depth;
      } else if (c == '}' && depth > 0) {
        --depth;
      }
    }
  }
  return out;
}

/* Parses one `dot` unit exactly like a `def`: after the `dot` keyword, `name(params) ret { body }`
 * is identical to a def, so `parse_def_head` + `parse_block` apply directly. No `Decl` is added to
 * the declaration table; only a tree for sema is needed. */
FunctionDef *parse_dot_unit(const Frontend &fe, int lo, OwnedModule &out) {
  std::vector<Tok> toks;
  int last = lo;
  for (const Tok &t : fe.toks) {
    if (t.line >= lo) {
      toks.push_back(t);
      last = t.line;
    }
  }
  Tok eof;
  eof.kind = "eof";
  eof.line = last;
  eof.col = 1;
  eof.gap = true;
  toks.push_back(eof);
  Parser p(std::move(toks), fe.type_names);
  p.expect("ident", "dot", "'dot'");
  auto fd = std::make_unique<FunctionDef>(lo);
  std::string name;
  std::vector<std::unique_ptr<Param>> params;
  TypeSyntaxPtr ret;
  p.parse_def_head(name, params, ret);
  fd->name = name;
  fd->form = "dot";
  fd->params = std::move(params);
  fd->ret = std::move(ret);
  fd->body = p.parse_block();
  fd->lo = lo;
  fd->hi = fd->body->close_line;
  for (const std::string &note : p.notes) {
    out.notes.push_back("dot '" + name + " ln" + std::to_string(lo) + ": " +
                        note);
  }
  return out.keep(std::move(fd));
}

} // namespace

FunctionDef *OwnedModule::keep(std::unique_ptr<FunctionDef> fn) {
  fns.push_back(std::move(fn));
  return fns.back().get();
}

const TypeSyntax *OwnedModule::keep_type(std::unique_ptr<TypeSyntax> t) {
  refs.push_back(std::move(t));
  return refs.back().get();
}

OwnedModule build_module(const Frontend &fe, std::string source_name) {
  OwnedModule out;
  /* Top-level unknown lines recorded in `top_unsupported` must fail explicitly: that line enters
   * neither the declaration table nor the parser, so without this check an unparsed line would
   * vanish and the file would still emit an object. Reported as unimplemented at the parse stage
   * with the line and its text. */
  if (!fe.top_unsupported.empty()) {
    const std::pair<int, std::string> &first = fe.top_unsupported.front();
    throw diag::CompileError{
        diag::Responsibility::Unimplemented, diag::Stage::Parse,
        diag::Span{first.first},
        "top-level line is neither a decl nor a stmt (unsupported): " +
            first.second};
  }
  /* `dot` units are invisible to declaration scanning, so they are parsed eagerly here, one per
   * top-level head line: a syntax error in the body is reported at once rather than at the call
   * site, otherwise a never-called unit would vanish along with its requirements. */
  const std::vector<DotHead> units = dot_heads(fe.code_lines);
  /* Reachability must be recomputed with unit bodies as roots: `Frontend::live` starts from
   * top-level statements and `tc_main` only, and unit bodies are not in the declaration table, so
   * functions called only from a method would be dropped as unreachable and then reported as
   * undefined at the call site. */
  LineSet roots = strict_root_lines(fe.decls, LineSet());
  for (const DotHead &h : units) {
    for (int ln = h.lo; ln <= h.hi; ++ln)
      roots.insert(ln);
  }
  const Closure live = closure(fe.decls, fe.code_lines, roots, false);
  for (size_t i = 0; i < fe.decls.size(); ++i) {
    const Decl &d = fe.decls[i];
    const int idx = static_cast<int>(i);
    if (d.kind == "type" && d.depth == 0) {
      scan_type(fe.code_lines, d, out);
    } else if (d.kind == "def" && d.depth == 0) {
      if (live.live.count(d.name) == 0) {
        /* Unreachable: not parsed, not added to the module, so syntax errors inside go unreported.
         * That matches the reference and must not change; but the skip still leaves a note with
         * name and line, otherwise it is impossible to tell a skipped error from a missing one. */
        out.notes.push_back("unreachable def '" + d.name +
                            "line: " + std::to_string(d.lo));
        continue;
      }
      ParsedDef pd = fe.parse_def(idx);
      /* Parse-time notes (body closing line mismatch, `U8(...)` casts resolved as type
       * conversions) go to `out.notes` and reach `hook.log` through the shell; they are never
       * promoted to errors. */
      take_notes(out, d, pd);
      out.ast.defs.push_back(out.keep(std::move(pd.fn)));
    } else if (d.kind == "label") {
      if (out.ast.label != nullptr) {
        throw diag::CompileError{diag::Responsibility::UserSource,
                                 diag::Stage::Parse, diag::Span{},
                                 "two top-level blocks in one file (the "
                                 "program root must be unique)"};
      }
      ParsedDef pd = fe.parse_def(idx);
      take_notes(out, d, pd);
      out.ast.label = out.keep(std::move(pd.fn));
    } else if ((d.kind == "var" || d.kind == "const") && d.depth == 0) {
      out.vars.push_back(parse_top_var(fe, d));
      out.ast.top_vars.push_back(out.vars.back().get());
    } else if (d.kind == "callconv" || d.kind == "extern") {
      /* Metadata declarations: `call_conv x86_64 windows_x64 (...)` and `extern windows_x64
       * kernel32`. `extern` has a consumer (the registered library name makes `kernel32.'Name'(...)`
       * resolve to a library), while `call_conv` is still unread: the backend uses the platform
       * default Win64 convention, which is exactly the declared register set and shadow space. */
      if (d.kind == "extern") {
        out.ast.extern_libs.push_back(d.name);
      } else {
        out.notes.push_back(d.kind + " '" + d.name + " ln" +
                            std::to_string(d.lo) + " skip");
      }
    }
  }
  for (const DotHead &head : units) {
    /* A unit body using syntax the frontend does not know yet (e.g. an angle-bracket cast) must
     * not fail the whole file, since an uncalled unit is irrelevant to the output; it is recorded
     * as a note and the call site still reports the method as unimplemented. */
    try {
      out.ast.dot_units.push_back(parse_dot_unit(fe, head.lo, out));
    } catch (const diag::CompileError &e) {
      out.notes.push_back("dot '" + head.name + " ln" +
                          std::to_string(head.lo) +
                          " parser error, skip: " + e.detail);
    }
  }
  out.ast.source_name = std::move(source_name);
  return out;
}

SplicedSource splice_prefix(const std::string &prefix, std::string src) {
  SplicedSource out;
  out.line_offset =
      static_cast<int>(std::count(prefix.begin(), prefix.end(), '\n'));
  src.insert(0, prefix);
  out.text = std::move(src);
  return out;
}

bool read_source_file(const std::string &path, std::string *out) {
  std::FILE *f = std::fopen(path.c_str(), "rb");
  if (f == nullptr)
    return false;
  out->clear();
  char buf[4096];
  std::size_t n = 0;
  while ((n = std::fread(buf, 1, sizeof buf, f)) > 0)
    out->append(buf, n);
  const bool ok = std::ferror(f) == 0;
  std::fclose(f);
  return ok;
}

} // namespace lower
} // namespace simplexc
