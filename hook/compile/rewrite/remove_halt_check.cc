/* remove_halt_check.cc - blank the switch halt self-check plus its zid (in place).
 *
 * Pure text work: no opt.ini, no subprocess, no platform API; the switch comes from Config.
 * Matches 4 contiguous lines (any indent, trailing space ignored) with A = vid<N>,
 * B = and_field_id<N>, C = zid<N> sharing the same N:
 *     if <A> > <B> {
 *         halt()
 *     }
 *     let <C> = <A> >= <B>
 */
#include "remove_halt_check.hh"

#include <cstring>
#include <string>
#include <vector>

#include "config.hh"
#include "source_parse.hh"
#include "support.hh"

namespace {

using tc::source::CodeRange;
using tc::source::find_func;
using tc::source::split_lines;

bool is_ws(char c) { return c == ' ' || c == '\t'; }
bool is_digit(char c) { return c >= '0' && c <= '9'; }
bool is_ident(char c) {
  return is_digit(c) || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
         c == '_';
}

/* Space out [0,len) of the line, keeping the trailing \r / \n so lines stay intact. */
void blank_line(char *l, size_t len) {
  size_t end = len;
  while (end > 0 && (l[end - 1] == '\n' || l[end - 1] == '\r'))
    --end;
  std::memset(l, ' ', end);
}

/* In-line cursor: skips whitespace, eats literals and identifiers, then requires the rest to
 * be blank. */
struct Cur {
  const char *s;
  size_t n;
  size_t i;
};

void skip_ws(Cur *c) {
  while (c->i < c->n && is_ws(c->s[c->i]))
    ++c->i;
}

/* Eats a literal after whitespace (e.g. "if", ">", "{"). */
bool eat(Cur *c, const char *lit) {
  skip_ws(c);
  const size_t k = std::strlen(lit);
  if (c->i + k > c->n || std::strncmp(c->s + c->i, lit, k) != 0)
    return false;
  c->i += k;
  return true;
}

/* Reads an identifier after whitespace. */
bool ident(Cur *c, std::string *out) {
  skip_ws(c);
  const size_t b = c->i;
  while (c->i < c->n && is_ident(c->s[c->i]))
    ++c->i;
  if (c->i == b)
    return false;
  out->assign(c->s + b, c->i - b);
  return true;
}

/* End of line: whitespace only, \r\n included in the span from split_lines. */
bool at_end(Cur *c) {
  while (c->i < c->n &&
         (is_ws(c->s[c->i]) || c->s[c->i] == '\r' || c->s[c->i] == '\n')) {
    ++c->i;
  }
  return c->i >= c->n;
}

/* True when name is <prefix><decimal>; writes the digits into *suffix. */
bool split_prefixed(const std::string &name, const char *prefix,
                    std::string *suffix) {
  const size_t k = std::strlen(prefix);
  if (name.size() <= k || std::strncmp(name.c_str(), prefix, k) != 0)
    return false;
  const std::string tail = name.substr(k);
  for (char ch : tail) {
    if (!is_digit(ch))
      return false;
  }
  *suffix = tail;
  return true;
}

/* Parses `if <A> > <B> {`. */
bool parse_if_line(const char *l, size_t n, std::string *a, std::string *b) {
  Cur c{l, n, 0};
  if (!eat(&c, "if"))
    return false;
  if (!ident(&c, a))
    return false;
  if (!eat(&c, ">"))
    return false;
  if (!ident(&c, b))
    return false;
  if (!eat(&c, "{"))
    return false;
  return at_end(&c);
}

/* Parses `halt()`. */
bool parse_halt_line(const char *l, size_t n) {
  Cur c{l, n, 0};
  std::string w;
  if (!ident(&c, &w) || w != "halt")
    return false;
  if (!eat(&c, "("))
    return false;
  if (!eat(&c, ")"))
    return false;
  return at_end(&c);
}

/* Parses a line holding only `}`. */
bool parse_close_line(const char *l, size_t n) {
  Cur c{l, n, 0};
  if (!eat(&c, "}"))
    return false;
  return at_end(&c);
}

/* Parses `let <C> = <A> >= <B>`. */
bool parse_let_line(const char *l, size_t n, std::string *c_name,
                    std::string *a, std::string *b) {
  Cur c{l, n, 0};
  if (!eat(&c, "let"))
    return false;
  if (!ident(&c, c_name))
    return false;
  if (!eat(&c, "="))
    return false;
  if (!ident(&c, a))
    return false;
  if (!eat(&c, ">="))
    return false;
  if (!ident(&c, b))
    return false;
  return at_end(&c);
}

/* Occurrences of an identifier in the whole text, bounded by is_ident so zid51 does not match
 * inside zid513. */
long count_ident(const char *src, size_t len, const std::string &name) {
  long cnt = 0;
  const size_t k = name.size();
  for (size_t i = 0; i + k <= len;) {
    if (src[i] == name[0] && std::memcmp(src + i, name.data(), k) == 0 &&
        (i == 0 || !is_ident(src[i - 1])) &&
        (i + k == len || !is_ident(src[i + k]))) {
      ++cnt;
      i += k;
    } else {
      ++i;
    }
  }
  return cnt;
}

} // namespace

namespace tc::rewrite {

bool RemoveHaltCheck::run(std::string &text, const Log &log) const {
  if (!tc::config::Config::instance().get_bool("opt", "dce") || text.empty())
    return false;
  char *src = text.data();
  const size_t len = text.size();

  const std::vector<CodeRange> lines = split_lines(std::string_view(src, len));

  /* mode_run extent, located by find_func in source_parse.hh. */
  const std::optional<CodeRange> fn =
      find_func(std::string_view(src, len), "def mode_run(", lines);
  if (!fn)
    return false; /* no mode_run: leave untouched */

  long removed = 0;
  for (std::size_t i = 1; i + 3 < lines.size(); ++i) {
    /* Only groups fully inside the function body; line offsets increase, so checking the
     * first and last line is enough. */
    if (lines[i].begin < fn->begin || lines[i + 3].begin >= fn->end)
      continue;
    const CodeRange &s0 = lines[i];
    std::string a, b;
    if (!parse_if_line(src + s0.begin, s0.end - s0.begin, &a, &b))
      continue;

    std::string sfx_a, sfx_b;
    if (!split_prefixed(a, "vid", &sfx_a))
      continue;
    if (!split_prefixed(b, "and_field_id", &sfx_b))
      continue;
    if (sfx_a != sfx_b)
      continue;

    const CodeRange &s1 = lines[i + 1];
    if (!parse_halt_line(src + s1.begin, s1.end - s1.begin))
      continue;
    const CodeRange &s2 = lines[i + 2];
    if (!parse_close_line(src + s2.begin, s2.end - s2.begin))
      continue;

    const CodeRange &s3 = lines[i + 3];
    std::string c_name, da, db;
    if (!parse_let_line(src + s3.begin, s3.end - s3.begin, &c_name, &da, &db))
      continue;
    std::string sfx_c;
    if (!split_prefixed(c_name, "zid", &sfx_c))
      continue;
    if (sfx_c != sfx_a || da != a || db != b)
      continue;

    /* zid must occur exactly once in the file; if referenced, deleting it breaks the build. */
    if (count_ident(src, len, c_name) != 1)
      continue;

    blank_line(src + s0.begin, s0.end - s0.begin);
    blank_line(src + s1.begin, s1.end - s1.begin);
    blank_line(src + s2.begin, s2.end - s2.begin);
    blank_line(src + s3.begin, s3.end - s3.begin);
    ++removed;
    i += 3; /* skip the 4 lines just blanked */
  }
  if (removed <= 0)
    return false;
  log.write("dce halt=" + std::to_string(removed));
  return true;
}

} // namespace tc::rewrite