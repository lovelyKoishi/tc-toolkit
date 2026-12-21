/* switch_assign.cc - rewrite the switch accumulator `vid |= v` to `vid = v` (in place).
 *
 * Pure text work: no opt.ini, no subprocess, no platform API; the switch comes from Config.
 * Matching is per vid, not per line:
 *   1. scan mode_run and record for each `vidN |= E` whether its host comment is com_switch_*;
 *   2. only vids whose drivers are all switches and at least 2 remain candidates;
 *   3. a candidate also needs one `var vidN = U* 0`, no plain assignment, a matching
 *      same-suffix same-expression `&=` right after each `|=`, `and_field_idN` occurring
 *      nowhere but its declaration and `&=`, and no other read of `vidN` up to the last `|=`;
 *   4. only then rewrite: `|=` becomes `= `, and_field decls and `&=` are blanked.
 *
 * Per-vid matching matters because a component comment block can mix drivers of other vids.
 * Segment membership comes from source_parse, not a local copy.
 */
#include "switch_assign.hh"

#include <cstring>
#include <map>
#include <optional>
#include <set>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

#include "config.hh"
#include "source_parse.hh"
#include "support.hh"

namespace {

using tc::source::CodeRange;
using tc::source::component_marker_type;
using tc::source::find_func;
using tc::source::line_body;
using tc::source::split_lines;

bool is_ws(char c) { return c == ' ' || c == '\t'; }
bool is_digit(char c) { return c >= '0' && c <= '9'; }
bool is_ident(char c) {
  return is_digit(c) || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
         c == '_';
}

void skip_ws(std::string_view s, std::size_t *i) {
  while (*i < s.size() && is_ws(s[*i]))
    ++*i;
}

bool eat(std::string_view s, std::size_t *i, std::string_view lit) {
  if (*i + lit.size() > s.size() || s.compare(*i, lit.size(), lit) != 0)
    return false;
  *i += lit.size();
  return true;
}

bool read_ident(std::string_view s, std::size_t *i, std::string *out) {
  skip_ws(s, i);
  const std::size_t b = *i;
  while (*i < s.size() && is_ident(s[*i]))
    ++*i;
  if (*i == b)
    return false;
  out->assign(s.substr(b, *i - b));
  return true;
}

bool at_end(std::string_view s, std::size_t i) {
  while (i < s.size() && (is_ws(s[i]) || s[i] == '\r' || s[i] == '\n'))
    ++i;
  return i >= s.size();
}

/* True when name is prefix + decimal digits; writes the digits into *suffix. */
bool prefixed_number(std::string_view name, std::string_view prefix,
                     std::string *suffix) {
  if (name.size() <= prefix.size() || name.substr(0, prefix.size()) != prefix)
    return false;
  const std::string_view tail = name.substr(prefix.size());
  for (char c : tail) {
    if (!is_digit(c))
      return false;
  }
  suffix->assign(tail);
  return true;
}

/* Segment markers are recognized by source_parse (component_marker_type):
 * `// <id> com_<type> ...` with optional leading whitespace; plain notes like
 * `// Output cache` are not markers. */

/* `var vidN = U<d> 0` */
bool parse_var_zero(std::string_view b, std::string *vid) {
  std::size_t i = 0;
  skip_ws(b, &i);
  if (!eat(b, &i, "var"))
    return false;
  if (!read_ident(b, &i, vid))
    return false;
  std::string suffix;
  if (!prefixed_number(*vid, "vid", &suffix))
    return false;
  skip_ws(b, &i);
  if (!eat(b, &i, "="))
    return false;
  if (i < b.size() && b[i] == '=')
    return false;
  skip_ws(b, &i);
  if (i >= b.size() || b[i] != 'U')
    return false;
  ++i;
  const std::size_t d = i;
  while (i < b.size() && is_digit(b[i]))
    ++i;
  if (i == d)
    return false;
  skip_ws(b, &i);
  if (i >= b.size() || b[i] != '0')
    return false;
  ++i;
  return at_end(b, i);
}

/* `var and_field_idN = ~vidN`. */
bool parse_and_decl(std::string_view b, std::string *and_name,
                    std::string *vid) {
  std::size_t i = 0;
  skip_ws(b, &i);
  if (!eat(b, &i, "var"))
    return false;
  if (!read_ident(b, &i, and_name))
    return false;
  std::string sa;
  if (!prefixed_number(*and_name, "and_field_id", &sa))
    return false;
  skip_ws(b, &i);
  if (!eat(b, &i, "="))
    return false;
  if (i < b.size() && b[i] == '=')
    return false;
  skip_ws(b, &i);
  if (!eat(b, &i, "~"))
    return false;
  skip_ws(b, &i);
  if (!read_ident(b, &i, vid))
    return false;
  std::string sv;
  if (!prefixed_number(*vid, "vid", &sv))
    return false;
  if (sa != sv)
    return false;
  return at_end(b, i);
}

/* `vidN |= E`; *pipe_off is the offset of `|` within the line body, used on rewrite. */
bool parse_or_line(std::string_view b, std::string *vid, std::string *expr,
                   std::size_t *pipe_off) {
  std::size_t i = 0;
  skip_ws(b, &i);
  if (!read_ident(b, &i, vid))
    return false;
  std::string suffix;
  if (!prefixed_number(*vid, "vid", &suffix))
    return false;
  skip_ws(b, &i);
  if (i + 1 >= b.size() || b[i] != '|' || b[i + 1] != '=')
    return false;
  *pipe_off = i;
  i += 2;
  skip_ws(b, &i);
  std::size_t e = b.size();
  while (e > i && (is_ws(b[e - 1]) || b[e - 1] == '\r' || b[e - 1] == '\n'))
    --e;
  if (e <= i)
    return false;
  expr->assign(b.substr(i, e - i));
  return true;
}

/* `and_field_idN &= E` */
bool parse_and_line(std::string_view b, std::string *and_name,
                    std::string *expr) {
  std::size_t i = 0;
  skip_ws(b, &i);
  if (!read_ident(b, &i, and_name))
    return false;
  std::string suffix;
  if (!prefixed_number(*and_name, "and_field_id", &suffix))
    return false;
  skip_ws(b, &i);
  if (i + 1 >= b.size() || b[i] != '&' || b[i + 1] != '=')
    return false;
  i += 2;
  skip_ws(b, &i);
  std::size_t e = b.size();
  while (e > i && (is_ws(b[e - 1]) || b[e - 1] == '\r' || b[e - 1] == '\n'))
    --e;
  if (e <= i)
    return false;
  expr->assign(b.substr(i, e - i));
  return true;
}

/* `vidN = ...` but not `==`; `|=` and `&=` never match since their first char is not '='. */
bool parse_plain_assign(std::string_view b, std::string *vid) {
  std::size_t i = 0;
  skip_ws(b, &i);
  if (!read_ident(b, &i, vid))
    return false;
  std::string suffix;
  if (!prefixed_number(*vid, "vid", &suffix))
    return false;
  skip_ws(b, &i);
  if (i >= b.size() || b[i] != '=')
    return false;
  if (i + 1 < b.size() && b[i + 1] == '=')
    return false;
  return true;
}

bool has_ident(std::string_view b, std::string_view name) {
  if (name.empty())
    return false;
  for (std::size_t i = 0; i + name.size() <= b.size(); ++i) {
    if (b.compare(i, name.size(), name) == 0 &&
        (i == 0 || !is_ident(b[i - 1])) &&
        (i + name.size() == b.size() || !is_ident(b[i + name.size()])))
      return true;
  }
  return false;
}

/* All `and_field_idN` identifiers on this line, including reads inside check/zid. */
void collect_and_refs(std::string_view b,
                      std::map<std::string, std::set<std::size_t>> *refs,
                      std::size_t line_idx) {
  constexpr std::string_view kKey = "and_field_id";
  for (std::size_t i = 0; i + kKey.size() <= b.size();) {
    if (b.compare(i, kKey.size(), kKey) == 0 &&
        (i == 0 || !is_ident(b[i - 1]))) {
      std::size_t j = i + kKey.size();
      while (j < b.size() && is_ident(b[j]))
        ++j;
      if (j > i + kKey.size()) {
        (*refs)[std::string(b.substr(i, j - i))].insert(line_idx);
      }
      i = j;
    } else {
      ++i;
    }
  }
}

bool is_comment_line(std::string_view b) {
  std::size_t i = 0;
  skip_ws(b, &i);
  return b.compare(i, 2, "//") == 0;
}

/* Driver statements follow an `if <cond> {` line; only "starts with if, ends with {" is
 * checked, since the condition shape varies (`(U1 vid)`, `(U1 0x0)`, `((U1 vid))`). */
bool is_if_open(std::string_view b) {
  std::size_t i = 0;
  skip_ws(b, &i);
  if (!eat(b, &i, "if"))
    return false;
  if (i < b.size() && is_ident(b[i]))
    return false; /* ifx */
  std::size_t e = b.size();
  while (e > 0 && (is_ws(b[e - 1]) || b[e - 1] == '\r' || b[e - 1] == '\n'))
    --e;
  return e > 0 && b[e - 1] == '{';
}

void blank_line(char *l, std::size_t len) {
  std::size_t end = len;
  while (end > 0 && (l[end - 1] == '\n' || l[end - 1] == '\r'))
    --end;
  std::memset(l, ' ', end);
}

} // namespace

namespace tc::rewrite {

bool SwitchAssign::run(std::string &text, const Log &log) const {
  if (!tc::config::Config::instance().get_bool("opt", "dce") || text.empty())
    return false;

  char *src = text.data();
  const std::size_t len = text.size();
  const std::string_view all(src, len);

  const std::vector<CodeRange> lines = split_lines(all);
  const std::optional<CodeRange> fn = find_func(all, "def mode_run(", lines);
  if (!fn)
    return false;

  struct OrRec {
    std::size_t line;
    std::size_t pipe_off;
    std::string expr;
    bool is_switch;
  };
  struct AndRec {
    std::string name;
    std::string expr;
  };

  std::map<std::string, std::vector<OrRec>> ors;
  std::map<std::string, std::vector<std::size_t>> decls;
  std::map<std::string, std::vector<std::size_t>> plain;
  std::map<std::size_t, AndRec> and_at;
  std::map<std::string, std::vector<std::size_t>> and_decls;
  std::map<std::string, std::set<std::size_t>> and_refs;

  bool cur_switch = false;
  for (std::size_t i = 0; i < lines.size(); ++i) {
    if (lines[i].begin < fn->begin || lines[i].begin >= fn->end)
      continue;
    const std::string_view body = line_body(all, lines[i]);
    if (const std::optional<std::string_view> marker =
            component_marker_type(body)) {
      cur_switch =
          (*marker == "com_switch_bit" || *marker == "com_switch_word");
      continue;
    }
    if (is_comment_line(body))
      continue; /* non-component comments do not count as and_field reads */

    std::string a, b, c;
    std::size_t poff = 0;
    if (parse_var_zero(body, &a)) {
      decls[a].push_back(i);
    } else if (parse_and_decl(body, &b, &a)) {
      and_decls[b].push_back(i);
    } else if (parse_or_line(body, &a, &b, &poff)) {
      ors[a].push_back(OrRec{i, poff, std::move(b), cur_switch});
    } else if (parse_and_line(body, &b, &c)) {
      and_at[i] = AndRec{b, c};
    } else if (parse_plain_assign(body, &a)) {
      plain[a].push_back(i);
    }
    collect_and_refs(body, &and_refs, i);
  }

  long vid_cnt = 0;
  long or_cnt = 0;

  for (const auto &entry : ors) {
    const std::string &vid = entry.first;
    const std::vector<OrRec> &vors = entry.second;

    /* Single driver: `0 | v` is folded anyway. */
    if (vors.size() < 2)
      continue;
    bool all_switch = true;
    for (const OrRec &o : vors) {
      if (!o.is_switch) {
        all_switch = false;
        break;
      }
    }
    if (!all_switch)
      continue;

    const auto dit = decls.find(vid);
    if (dit == decls.end() || dit->second.size() != 1)
      continue;
    if (plain.find(vid) != plain.end())
      continue;

    const std::size_t decl_line = dit->second[0];
    const std::size_t last_or = vors.back().line;
    if (decl_line > last_or)
      continue; /* decl after the last |=: unexpected shape, leave untouched */

    /* Drivers sit right after an `if <cond> {` line; otherwise leave untouched. */
    bool if_ok = true;
    for (const OrRec &o : vors) {
      if (o.line == 0 || !is_if_open(line_body(all, lines[o.line - 1]))) {
        if_ok = false;
        break;
      }
    }
    if (!if_ok)
      continue;

    std::string suffix;
    if (!prefixed_number(vid, "vid", &suffix))
      continue;
    const std::string an = "and_field_id" + suffix;
    const auto adit = and_decls.find(an);
    if (adit == and_decls.end() || adit->second.size() != 1)
      continue;
    const std::size_t and_decl_line = adit->second[0];

    /* Each |= must be followed by a &= with the same suffix and expression. */
    std::set<std::size_t> and_lines;
    bool ok = true;
    for (const OrRec &o : vors) {
      const auto ait = and_at.find(o.line + 1);
      if (ait == and_at.end() || ait->second.name != an ||
          ait->second.expr != o.expr) {
        ok = false;
        break;
      }
      and_lines.insert(o.line + 1);
    }
    if (!ok)
      continue;

    /* and_field may appear only in its declaration and &= lines, which also proves the
     * check/zid reads are gone; extra reads skip the whole vid. */
    const auto rit = and_refs.find(an);
    if (rit == and_refs.end())
      continue;
    std::set<std::size_t> expected = and_lines;
    expected.insert(and_decl_line);
    if (rit->second != expected)
      continue;

    /* No reads of vid between the declaration and the last |= outside the allowed lines. */
    std::set<std::size_t> allowed;
    allowed.insert(decl_line);
    allowed.insert(and_decl_line);
    for (const OrRec &o : vors)
      allowed.insert(o.line);
    allowed.insert(and_lines.begin(), and_lines.end());
    for (std::size_t k = decl_line; k <= last_or; ++k) {
      if (allowed.find(k) != allowed.end())
        continue;
      if (has_ident(line_body(all, lines[k]), vid)) {
        ok = false;
        break;
      }
    }
    if (!ok)
      continue;

    /* Apply: `|=` becomes `= ` (same length); and_field decl and &= lines are blanked. */
    for (const OrRec &o : vors) {
      const std::size_t pipe = lines[o.line].begin + o.pipe_off;
      src[pipe] = '=';
      src[pipe + 1] = ' ';
    }
    for (std::size_t l : and_lines)
      blank_line(src + lines[l].begin, lines[l].end - lines[l].begin);
    blank_line(src + lines[and_decl_line].begin,
               lines[and_decl_line].end - lines[and_decl_line].begin);

    ++vid_cnt;
    or_cnt += static_cast<long>(vors.size());
  }

  if (vid_cnt <= 0)
    return false;
  log.write("dce switch=" + std::to_string(vid_cnt) +
            " or=" + std::to_string(or_cnt));
  return true;
}

} // namespace tc::rewrite