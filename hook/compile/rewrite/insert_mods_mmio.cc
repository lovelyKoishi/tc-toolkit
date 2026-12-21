/* insert_mods_mmio.cc - see insert_mods_mmio.hh. */
#include "insert_mods_mmio.hh"

#include <cstdio>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

#include "config.hh"
#include "source_parse.hh"
#include "support.hh"

using tc::source::CodeRange;
using tc::source::DataComponent;
using tc::source::find_func;
using tc::source::line_body;
using tc::source::scan_data_components;
using tc::source::split_lines;
using tc::source::starts_with;

namespace tc::rewrite {
namespace {

/* MMIO window base: an index at or above it is a mod request (64 KiB window). */
constexpr std::string_view kMmioTop = "0xffff0000";
/* Components smaller than this are never wrapped. */
constexpr unsigned long long kMinSize = 4096;

constexpr std::string_view kStoreHead = "store(";
/* Index arithmetic is widened to U64 and re-cast to the register width (`U8`/`U16`/`U32`
 * directly after the constant's `U`): `Int ((U64 ((U8 vid<K>))) & <mask>)`. */
constexpr std::string_view kIntCast = " + Int ((U64 ((U";
constexpr std::string_view kAndTail = " & ";
constexpr std::string_view kValSep = "), (U32 ";
/* Big-endian only: locator strings for `Int (<C> - ((U64 ((U8 vid)) & <mask>))`. */
constexpr std::string_view kBeCast = " + Int (";
constexpr std::string_view kBeIdx = " - ((U64 ((U";
constexpr std::string_view kBeValSep = ")), (U32 ";

struct StoreHit {
  std::string comp; /* `#DATA_...`, trailing spaces stripped */
  std::string idx;  /* address-slot vid: the mods identity */
  std::string val;  /* value-slot vid, independent of idx */
  unsigned long long mask = 0;
  unsigned long long tail_off =
      0; /* big-endian only: address constant C = size - 4 */
  bool big_endian = false;
};

bool is_digit(char c) { return c >= '0' && c <= '9'; }

/* Generated code is indented: match after trimming leading whitespace, re-indent on write. */
std::string_view trim_left(std::string_view s) {
  std::size_t i = 0;
  while (i < s.size() && (s[i] == ' ' || s[i] == '\t'))
    ++i;
  return s.substr(i);
}

/* Parses the index core right after the `U` of `((U64 ((U<w> vid<K>))) & <mask>`: width
 * digits, `vid<K>`, exactly 3 closing parens, then the decimal mask. On success *next points
 * past the mask. */
bool parse_index_u64(std::string_view inner, std::size_t q,
                     std::string_view *idx, unsigned long long *mask,
                     std::size_t *next) {
  const std::size_t w = q;
  while (q < inner.size() && is_digit(inner[q]))
    ++q;
  if (q == w || q >= inner.size() || inner[q] != ' ')
    return false;
  ++q;

  if (!starts_with(inner.substr(q), "vid"))
    return false;
  const std::size_t r = inner.find(')', q);
  if (r == std::string_view::npos)
    return false;
  *idx = inner.substr(q, r - q);

  q = r;
  std::size_t closers = 0;
  while (q < inner.size() && inner[q] == ')') {
    ++q;
    ++closers;
  }
  if (closers != 3)
    return false;
  if (inner.compare(q, kAndTail.size(), kAndTail) != 0)
    return false;
  q += kAndTail.size();

  unsigned long long m = 0;
  std::size_t digits = 0;
  while (q < inner.size() && is_digit(inner[q])) {
    m = m * 10 + static_cast<unsigned long long>(inner[q] - '0');
    ++q;
    ++digits;
  }
  if (digits == 0)
    return false;
  *mask = m;
  *next = q;
  return true;
}

/* Value slot: `vid<V>`, or one extra cast for narrow registers (`((U<w> vid<V>))`). Takes
 * the text after `, (U32 ` with the expression's final `)` already stripped. */
bool parse_val_vid(std::string_view s, std::string_view *vid) {
  if (!starts_with(s, "vid")) {
    if (!starts_with(s, "(("))
      return false;
    std::size_t q = 2;
    if (q >= s.size() || s[q] != 'U')
      return false;
    ++q;
    const std::size_t w = q;
    while (q < s.size() && is_digit(s[q]))
      ++q;
    if (q == w || q >= s.size() || s[q] != ' ')
      return false;
    ++q;
    if (!starts_with(s.substr(q), "vid"))
      return false;
    s.remove_prefix(q);
    if (s.size() < 2 || s[s.size() - 2] != ')' || s[s.size() - 1] != ')')
      return false;
    s.remove_suffix(2);
  }
  std::size_t d = 3; /* digits only after "vid" */
  while (d < s.size() && is_digit(s[d]))
    ++d;
  if (d != s.size())
    return false;
  *vid = s;
  return true;
}

/* Strict little-endian store shape:
 *     store(<comp> + Int ((U64 ((U<w> vid<K>))) & <mask>), (U32 vid<V>))
 * Narrow values carry one more cast: `(U32 ((U<w> vid<V>)))`. False on any mismatch, so the
 * caller leaves the text untouched. */
bool parse_store_port_le(std::string_view body, StoreHit *hit) {
  if (!starts_with(body, kStoreHead))
    return false;
  if (body.size() < kStoreHead.size() + 2 || body.back() != ')')
    return false;
  const std::string_view inner =
      body.substr(kStoreHead.size(), body.size() - kStoreHead.size() - 1);

  const std::size_t p = inner.find(kIntCast);
  if (p == std::string_view::npos || p == 0)
    return false;
  std::string_view comp = inner.substr(0, p);
  while (!comp.empty() && comp.back() == ' ')
    comp.remove_suffix(1);
  if (!starts_with(comp, "#DATA_"))
    return false;

  std::string_view idx;
  unsigned long long mask = 0;
  std::size_t q = 0;
  if (!parse_index_u64(inner, p + kIntCast.size(), &idx, &mask, &q))
    return false;

  if (inner.compare(q, kValSep.size(), kValSep) != 0)
    return false;
  q += kValSep.size();
  if (inner.size() <= q + 1)
    return false;
  std::string_view val;
  if (!parse_val_vid(inner.substr(q, inner.size() - q - 1), &val))
    return false;

  hit->comp.assign(comp);
  hit->idx.assign(idx);
  hit->val.assign(val);
  hit->mask = mask;
  return true;
}

/* Strict big-endian store shape:
 *     store(<comp> + Int (<C> - ((U64 ((U<w> vid<K>))) & <mask>)), (U32 vid<V>))
 * The address-slot vid is the mods identity; the value-slot vid is independent of it.
 * False on any mismatch, so the caller leaves the text untouched. */
bool parse_store_port_be(std::string_view body, StoreHit *hit) {
  if (!starts_with(body, kStoreHead))
    return false;
  if (body.size() < kStoreHead.size() + 2 || body.back() != ')')
    return false;
  const std::string_view inner =
      body.substr(kStoreHead.size(), body.size() - kStoreHead.size() - 1);

  const std::size_t p = inner.find(kBeCast);
  if (p == std::string_view::npos || p == 0)
    return false;
  std::string_view comp = inner.substr(0, p);
  while (!comp.empty() && comp.back() == ' ')
    comp.remove_suffix(1);
  if (!starts_with(comp, "#DATA_"))
    return false;

  std::size_t q = p + kBeCast.size();
  unsigned long long tail_off = 0;
  std::size_t digits = 0;
  while (q < inner.size() && is_digit(inner[q])) {
    tail_off = tail_off * 10 + static_cast<unsigned long long>(inner[q] - '0');
    ++q;
    ++digits;
  }
  if (digits == 0)
    return false;

  if (inner.compare(q, kBeIdx.size(), kBeIdx) != 0)
    return false;
  q += kBeIdx.size();

  std::string_view idx;
  unsigned long long mask = 0;
  if (!parse_index_u64(inner, q, &idx, &mask, &q))
    return false;

  if (inner.compare(q, kBeValSep.size(), kBeValSep) != 0)
    return false;
  q += kBeValSep.size();
  if (inner.size() <= q + 1)
    return false;
  std::string_view val;
  if (!parse_val_vid(inner.substr(q, inner.size() - q - 1), &val))
    return false;

  hit->comp.assign(comp);
  hit->idx.assign(idx);
  hit->val.assign(val);
  hit->mask = mask;
  hit->tail_off = tail_off;
  hit->big_endian = true;
  return true;
}

int brace_delta(std::string_view s) {
  int d = 0;
  for (char c : s) {
    if (c == '{')
      ++d;
    else if (c == '}')
      --d;
  }
  return d;
}

/* One read-path line pair, both endiannesses:
 *     load_port_<N> = Int (U32 vid<K> | literal) & <mask>
 *     let value_<N> = load(<U32>, #DATA_<id> + load_port_<N>)          little-endian
 *     let value_<N> = load(<U32>, #DATA_<id> + <C> - load_port_<N>)    big-endian
 * Only these two shapes are rewritten. */
struct ReadHit {
  std::string name; /* value_<N> */
  std::string comp; /* #DATA_<id> */
  std::string idx;  /* vid<K> or a literal (`0x0` in the big-endian sample) */
  std::string rhs;  /* load(<U32>, ...), copied into the ternary as is */
  unsigned long long mask = 0;
  unsigned long long tail_off =
      0; /* big-endian only: last-slot offset C = size - 4 */
  bool big_endian = false;
};

bool parse_load_port_le(std::string_view prep, std::string_view use,
                        ReadHit *out) {
  constexpr std::string_view kPort = "load_port_";
  if (!starts_with(prep, kPort))
    return false;
  const std::size_t eq = prep.find(" = Int (U32 ");
  if (eq == std::string_view::npos)
    return false;
  const std::string_view port = prep.substr(0, eq); /* load_port_<N> */
  const std::string_view num = port.substr(kPort.size());
  if (num.empty())
    return false;
  for (char c : num) {
    if (!is_digit(c))
      return false;
  }
  const std::string_view q_head = " = Int (U32 ";
  std::size_t q = eq + q_head.size();
  const std::size_t r = prep.find(')', q);
  if (r == std::string_view::npos)
    return false;
  const std::string_view idx = prep.substr(q, r - q);
  if (!starts_with(idx, "vid"))
    return false;
  constexpr std::string_view kAnd = " & ";
  if (prep.compare(r + 1, kAnd.size(), kAnd) != 0)
    return false;
  std::size_t p = r + 1 + kAnd.size();
  unsigned long long mask = 0;
  std::size_t digits = 0;
  while (p < prep.size() && is_digit(prep[p])) {
    mask = mask * 10 + static_cast<unsigned long long>(prep[p] - '0');
    ++p;
    ++digits;
  }
  if (digits == 0 || p != prep.size())
    return false;

  std::string head = "let value_";
  head.append(num);
  head.append(" = load(<U32>, ");
  if (!starts_with(use, head))
    return false;
  std::string tail = " + ";
  tail.append(port);
  tail.append(")");
  if (use.size() <= head.size() + tail.size())
    return false;
  if (use.substr(use.size() - tail.size()) != tail)
    return false;
  const std::string_view comp =
      use.substr(head.size(), use.size() - head.size() - tail.size());
  if (!starts_with(comp, "#DATA_"))
    return false;

  out->name = "value_" + std::string(num);
  out->comp.assign(comp);
  out->idx.assign(idx);
  out->rhs =
      "load(<U32>, " + std::string(comp) + " + " + std::string(port) + ")";
  out->mask = mask;
  return true;
}

/* Mod port index: a vid variable or a literal (`0x0` = constant-folded port 0). */
bool is_index_literal(std::string_view s) {
  if (s.size() >= 3 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
    s.remove_prefix(2);
    for (char c : s) {
      if (!is_digit(c) && !(c >= 'a' && c <= 'f') && !(c >= 'A' && c <= 'F'))
        return false;
    }
    return !s.empty();
  }
  for (char c : s) {
    if (!is_digit(c))
      return false;
  }
  return !s.empty();
}

/* Big-endian read path: same shape with the reversed tail, `#DATA_<id> + <C> - load_port_<N>`,
 * where <C> is the component size minus 4 (see ReadHit::tail_off). False on any mismatch, so
 * the caller leaves the text untouched. */
bool parse_load_port_be(std::string_view prep, std::string_view use,
                        ReadHit *out) {
  constexpr std::string_view kPort = "load_port_";
  if (!starts_with(prep, kPort))
    return false;
  const std::size_t eq = prep.find(" = Int (U32 ");
  if (eq == std::string_view::npos)
    return false;
  const std::string_view port = prep.substr(0, eq); /* load_port_<N> */
  const std::string_view num = port.substr(kPort.size());
  if (num.empty())
    return false;
  for (char c : num) {
    if (!is_digit(c))
      return false;
  }
  constexpr std::string_view kHead = " = Int (U32 ";
  std::size_t q = eq + kHead.size();
  const std::size_t r = prep.find(')', q);
  if (r == std::string_view::npos)
    return false;
  const std::string_view idx = prep.substr(q, r - q);
  if (!starts_with(idx, "vid") && !is_index_literal(idx))
    return false;
  constexpr std::string_view kAnd = " & ";
  if (prep.compare(r + 1, kAnd.size(), kAnd) != 0)
    return false;
  std::size_t p = r + 1 + kAnd.size();
  unsigned long long mask = 0;
  std::size_t digits = 0;
  while (p < prep.size() && is_digit(prep[p])) {
    mask = mask * 10 + static_cast<unsigned long long>(prep[p] - '0');
    ++p;
    ++digits;
  }
  if (digits == 0 || p != prep.size())
    return false;

  std::string head = "let value_";
  head.append(num);
  head.append(" = load(<U32>, ");
  if (!starts_with(use, head))
    return false;
  if (use.back() != ')')
    return false;
  const std::string_view mid =
      use.substr(head.size(), use.size() - head.size() - 1);
  /* Middle: `#DATA_<id> + <C> - <port>`. */
  const std::size_t minus = mid.rfind(" - ");
  if (minus == std::string_view::npos)
    return false;
  if (mid.substr(minus + 3) != port)
    return false;
  const std::string_view left = mid.substr(0, minus); /* #DATA_... + <C> */
  const std::size_t plus = left.rfind(" + ");
  if (plus == std::string_view::npos)
    return false;
  const std::string_view comp = left.substr(0, plus);
  if (!starts_with(comp, "#DATA_"))
    return false;
  unsigned long long tail_off = 0;
  std::size_t digits2 = 0;
  for (char c : left.substr(plus + 3)) {
    if (!is_digit(c))
      return false;
    tail_off = tail_off * 10 + static_cast<unsigned long long>(c - '0');
    ++digits2;
  }
  if (digits2 == 0)
    return false;

  out->name = "value_" + std::string(num);
  out->comp.assign(comp);
  out->idx.assign(idx);
  out->rhs = "load(<U32>, " + std::string(comp) + " + " +
             std::to_string(tail_off) + " - " + std::string(port) + ")";
  out->mask = mask;
  out->tail_off = tail_off;
  out->big_endian = true;
  return true;
}

/* Split a line into content and EOL: rewrite the content only, then re-attach the EOL. */
struct SplitLine {
  std::string_view body;
  std::string_view eol;
};
SplitLine split_line(std::string_view raw) {
  std::size_t n = raw.size();
  std::size_t e = n;
  while (e > 0 && (raw[e - 1] == '\n' || raw[e - 1] == '\r'))
    --e;
  return SplitLine{raw.substr(0, e), raw.substr(e)};
}

std::string_view trim_right(std::string_view s) {
  std::size_t n = s.size();
  while (n > 0 && (s[n - 1] == ' ' || s[n - 1] == '\t'))
    --n;
  return s.substr(0, n);
}

/* The port label lives in the comment line above the port:
 *     // 3 com_load_port 32 6951584130599049155 Instruction
 * It may be empty (line ends at the hash) or contain spaces (`screen read`). Returns false on
 * any mismatch, which the caller treats as "no label". */
bool parse_load_port_label(std::string_view line, std::string_view *label) {
  constexpr std::string_view kPort = "com_load_port";
  if (!starts_with(line, "//"))
    return false;
  std::size_t p = 2;
  auto skip_ws = [&]() {
    while (p < line.size() && (line[p] == ' ' || line[p] == '\t'))
      ++p;
  };
  auto skip_digits = [&]() {
    const std::size_t b = p;
    while (p < line.size() && is_digit(line[p]))
      ++p;
    return p > b;
  };
  skip_ws();
  if (!skip_digits()) /* <port number> */
    return false;
  skip_ws();
  if (p + kPort.size() > line.size()) /* keep compare() in range */
    return false;
  if (line.compare(p, kPort.size(), kPort) != 0)
    return false;
  p += kPort.size();
  if (p < line.size() && line[p] != ' ' && line[p] != '\t')
    return false;
  skip_ws();
  if (!skip_digits()) /* <bit width> */
    return false;
  skip_ws();
  if (!skip_digits()) /* <component hash> */
    return false;
  if (p < line.size() && line[p] != ' ' && line[p] != '\t')
    return false;
  *label = trim_right(trim_left(line.substr(p)));
  return true;
}

/* ASCII case-insensitive substring test; other bytes compare as is (UTF-8 safe). */
bool contains_ci(std::string_view hay, std::string_view needle) {
  auto lower = [](char c) {
    return c >= 'A' && c <= 'Z' ? static_cast<char>(c - 'A' + 'a') : c;
  };
  if (needle.empty() || needle.size() > hay.size())
    return false;
  for (std::size_t i = 0; i + needle.size() <= hay.size(); ++i) {
    std::size_t j = 0;
    while (j < needle.size() && lower(hay[i + j]) == lower(needle[j])) {
      ++j;
    }
    if (j == needle.size())
      return true;
  }
  return false;
}

/* Labels whose read ports must not be wrapped; returns the log reason (ASCII only):
 *   inst  - instruction stream (`Instruction` / `Instructions`), used by the mod protocol;
 *   the CJK instruction label - same, logged as `zhiling` because logs are ASCII only;
 *   nomod - port explicitly disabled by the user. */
const char *label_skip_reason(std::string_view label) {
  if (contains_ci(label, "inst"))
    return "inst";
  if (label.find("指令") != std::string_view::npos)
    return "zhiling";
  if (contains_ci(label, "nomod"))
    return "nomod";
  return nullptr;
}

/* The label comment for read port i sits right above its `load_port_<N>`; if the previous
 * line is not a port comment there is no label. */
const char *read_port_skip_reason(std::string_view src,
                                  const std::vector<CodeRange> &lines,
                                  std::size_t i) {
  if (i == 0)
    return nullptr;
  const std::string_view prev = trim_left(line_body(src, lines[i - 1]));
  std::string_view label;
  if (!parse_load_port_label(prev, &label))
    return nullptr;
  return label_skip_reason(label);
}

} // namespace

bool InsertModsMmio::run(std::string &text, const Log &log) const {
  if (!tc::config::Config::instance().get_bool("mods", "mods"))
    return false;
  /* Only the in-house compiler knows this builtin. */
  if (!tc::config::Config::instance().compiler_on())
    return false;
  if (text.empty())
    return false;

  const std::string_view src(text);
  const std::vector<CodeRange> lines = split_lines(src);

  /* Wrapped components: `#DATA_... = Ptr <addr>` with `c_alloc(<n>) >= kMinSize`. */
  std::unordered_map<std::string, unsigned long long> comps;
  for (const DataComponent &c : scan_data_components(src)) {
    if (c.size >= kMinSize)
      comps.emplace(c.name, c.size);
  }
  if (comps.empty())
    return false;

  const std::optional<CodeRange> fn = find_func(src, "def mode_run(", lines);
  if (!fn)
    return false;

  std::string out;
  out.reserve(text.size() + text.size() / 16);

  long traps = 0;
  long reads = 0;
  std::size_t i = 0;
  while (i < lines.size()) {
    const std::string_view body = trim_left(line_body(src, lines[i]));
    bool wrapped = false;

    if (i + 1 < lines.size() && lines[i].begin >= fn->begin &&
        lines[i].begin < fn->end) {
      const std::string_view nxt = trim_left(line_body(src, lines[i + 1]));
      ReadHit rh;
      if (parse_load_port_le(body, nxt, &rh) ||
          parse_load_port_be(body, nxt, &rh)) {
        const auto it = comps.find(rh.comp);
        if (it != comps.end() && rh.mask + 1 == it->second &&
            /* Big-endian tail constant C = size - 4: only wrap when C + 4 == size. */
            (!rh.big_endian || rh.tail_off + 4 == it->second)) {
          /* A skip label means the port belongs to the mod protocol itself; leave it. */
          const char *skip = read_port_skip_reason(src, lines, i);
          if (skip != nullptr) {
            char site[128];
            std::snprintf(site, sizeof site, "mods %s rskip reason=%s line=%zu",
                          rh.big_endian ? "be" : "le", skip, i + 1);
            log.write(site);
          } else {
            /* Keep the port line; replace the load line with a ternary, one line for one. */
            out.append(
                src.substr(lines[i].begin, lines[i].end - lines[i].begin));
            const SplitLine sl = split_line(src.substr(
                lines[i + 1].begin, lines[i + 1].end - lines[i + 1].begin));
            std::size_t ws = 0;
            while (ws < sl.body.size() &&
                   (sl.body[ws] == ' ' || sl.body[ws] == '\t'))
              ++ws;
            out.append(sl.body.substr(0, ws));
            /* Keep `let`: the ternary is a single assignment, no need for a mutable binding. */
            out.append("let ");
            out.append(rh.name);
            out.append(" = (U32 ");
            out.append(rh.idx);
            out.append(") < ");
            out.append(kMmioTop);
            out.append(" ? ");
            out.append(rh.rhs);
            out.append(" : builtin_handle_mods_mmio_read(");
            out.append(rh.comp);
            out.append(", ");
            out.append(std::to_string(it->second));
            out.append(", U32 ");
            out.append(rh.idx);
            out.append(")");
            out.append(sl.eol);

            char site[256];
            std::snprintf(
                site, sizeof site,
                "mods %s rsite comp=%s size=%llu idx=%s val=%s line=%zu",
                rh.big_endian ? "be" : "le", rh.comp.c_str(), it->second,
                rh.idx.c_str(), rh.name.c_str(), i + 2);
            log.write(site);
            ++reads;
            i += 2;
            continue;
          }
        }
      }
    }
    if (lines[i].begin >= fn->begin && lines[i].begin < fn->end &&
        starts_with(body, "if Bool (U1 ") && !body.empty() &&
        body.back() == '{') {
      /* Find the block end by brace balance; store blocks hold no string literals. */
      int depth = brace_delta(body);
      std::size_t j = i + 1;
      for (; j < lines.size() && depth > 0; ++j) {
        depth += brace_delta(line_body(src, lines[j]));
      }
      if (depth == 0) {
        const std::size_t close = j - 1;
        /* The block must contain exactly one wrappable store. */
        std::size_t hits = 0;
        std::size_t hit_line = 0; /* 0-based line index of the matching store */
        StoreHit hit;
        for (std::size_t k = i + 1; k < close; ++k) {
          StoreHit h;
          const std::string_view kb = trim_left(line_body(src, lines[k]));
          if (!parse_store_port_le(kb, &h) && !parse_store_port_be(kb, &h))
            continue;
          const auto it = comps.find(h.comp);
          if (it == comps.end())
            continue;
          if (h.mask + 1 != it->second)
            continue; /* mask must equal size - 1 */
          /* Big-endian address constant C = size - 4: only wrap when C + 4 == size. */
          if (h.big_endian && h.tail_off + 4 != it->second)
            continue;
          hit = h;
          hit_line = k;
          ++hits;
        }
        if (hits == 1) {
          const unsigned long long size = comps[hit.comp];
          for (std::size_t k = i; k <= close; ++k) {
            const SplitLine sl = split_line(
                src.substr(lines[k].begin, lines[k].end - lines[k].begin));
            if (k == i) {
              out.append(sl.body);
              out.append(" if (U32 ");
              out.append(hit.idx);
              out.append(") < ");
              out.append(kMmioTop);
              out.append(" {");
            } else if (k == close) {
              /* Close the inner if, open else, then let the original `}` close the outer if;
               * the else part follows the original indent. */
              std::size_t ws = 0;
              while (ws < sl.body.size() &&
                     (sl.body[ws] == ' ' || sl.body[ws] == '\t')) {
                ++ws;
              }
              out.append(sl.body.substr(0, ws));
              out.append("} else { builtin_handle_mods_mmio_write(");
              out.append(hit.comp);
              out.append(", ");
              out.append(std::to_string(size));
              out.append(", U32 ");
              out.append(hit.idx);
              out.append(", U32 ");
              out.append(hit.val);
              /* No semicolon: Simplex ends statements by line/bracket, `;` is a syntax error. */
              out.append(") } ");
              out.append(sl.body.substr(ws));
            } else {
              out.append(sl.body);
            }
            out.append(sl.eol);
          }
          /* One diagnostic per site; feed `idx` a value >= 0xffff0000 to trigger it. */
          char site[256];
          std::snprintf(
              site, sizeof site,
              "mods %s wsite comp=%s size=%llu idx=%s val=%s line=%zu",
              hit.big_endian ? "be" : "le", hit.comp.c_str(), size,
              hit.idx.c_str(), hit.val.c_str(), hit_line + 1);
          log.write(site);
          ++traps;
          i = close + 1;
          wrapped = true;
        }
      }
    }
    if (!wrapped) {
      out.append(src.substr(lines[i].begin, lines[i].end - lines[i].begin));
      ++i;
    }
  }

  if (traps == 0 && reads == 0)
    return false; /* nothing rewritten: keep the old buffer */
  text.swap(out);

  char buf[96];
  std::snprintf(buf, sizeof buf, "mods traps=%ld reads=%ld comps=%zu", traps,
                reads, comps.size());
  log.write(buf);
  return true;
}

} // namespace tc::rewrite