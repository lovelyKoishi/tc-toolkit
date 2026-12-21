/* remove_state_store.cc - drop orphan #SIMULATION_STATE stores inside mode_run (in place).
 *
 * Pure text work: no opt.ini, no subprocess, no platform API; the switch comes from Config.
 *
 * Rules:
 *   - function extent: `def mode_run(` up to the next column-0 `def` (or EOF);
 *   - scan range: the per-tick main loop via source_parse::find_cycle_loop; no loop means
 *     no rewrite;
 *   - segment membership follows the nearest `// <id> com_<type>` marker line; stores in a
 *     `com_input_event` segment are kept (their consumers live outside this function);
 *   - every `#SIMULATION_STATE` in a line is inspected, not just the first: `load(<W>, #SIM + N)`
 *     keeps N, `store(#SIM + N,` makes N a candidate, `#SIM + N + Int/U../S..(` marks an
 *     indexed line that is kept whole;
 *   - a line inside the loop, not indexed and not in com_input_event, whose candidate slot is
 *     not kept is blanked in place (keeping \r\n), so length, line numbers and pointers stay.
 *
 * Side effect the caller must know: the same buffer backs capture/fallback source, so hook_src
 * must be written and its sha computed before rewriting.
 */
#include "remove_state_store.hh"

#include <cstring>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>

#include "config.hh"
#include "source_parse.hh"
#include "support.hh"

namespace {

const char kSim[] = "#SIMULATION_STATE";
const size_t kSimLen = sizeof(kSim) - 1;
const size_t kNone = (size_t)-1;

bool is_ws(char c) { return c == ' ' || c == '\t'; }
bool is_digit(char c) { return c >= '0' && c <= '9'; }
bool is_ident(char c) {
  return is_digit(c) || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
         c == '_';
}

/* Index of the first kSim in [0, n) starting at pos, or kNone. */
size_t find_sim(const char *l, size_t n, size_t pos) {
  for (size_t i = pos; i + kSimLen <= n; ++i) {
    if (l[i] == '#' && std::memcmp(l + i, kSim, kSimLen) == 0)
      return i;
  }
  return kNone;
}

/* Parses `\s*\+\s*<decimal slot>` from i (right after kSim). On success returns the slot,
 * *end_digits is the index right after the digits (whitespace not yet skipped) and *next is
 * the first non-blank char after them (0 at end of line). Returns -1 on failure. */
long parse_plus_slot(const char *l, size_t n, size_t i, size_t *end_digits,
                     char *next) {
  *next = 0;
  while (i < n && is_ws(l[i]))
    ++i;
  if (i >= n || l[i] != '+')
    return -1;
  ++i;
  while (i < n && is_ws(l[i]))
    ++i;
  if (i >= n || !is_digit(l[i]))
    return -1;
  long slot = 0;
  while (i < n && is_digit(l[i])) {
    slot = slot * 10 + (l[i] - '0');
    ++i;
  }
  *end_digits = i;
  size_t j = i;
  while (j < n && is_ws(l[j]))
    ++j;
  *next = (j < n) ? l[j] : 0;
  return slot;
}

/* True when l[0..i) ends with `load\s*\(\s*<\w+>\s*,\s*`: the #SIM at i is a load arg. */
bool preceded_by_load(const char *l, size_t i) {
  size_t p = i;
  while (p > 0 && is_ws(l[p - 1]))
    --p;
  if (p == 0 || l[p - 1] != ',')
    return false;
  --p;
  while (p > 0 && is_ws(l[p - 1]))
    --p;
  if (p == 0 || l[p - 1] != '>')
    return false;
  --p;
  const size_t e = p;
  while (p > 0 && is_ident(l[p - 1]))
    --p;
  if (p == e)
    return false; /* \w+ needs at least one char */
  if (p == 0 || l[p - 1] != '<')
    return false;
  --p;
  while (p > 0 && is_ws(l[p - 1]))
    --p;
  if (p == 0 || l[p - 1] != '(')
    return false;
  --p;
  while (p > 0 && is_ws(l[p - 1]))
    --p;
  return p >= 4 && std::strncmp(l + p - 4, "load", 4) == 0;
}

/* True when l[0..i) ends with `store\s*\(\s*`: the #SIM at i is the first store arg. */
bool preceded_by_store(const char *l, size_t i) {
  size_t p = i;
  while (p > 0 && is_ws(l[p - 1]))
    --p;
  if (p == 0 || l[p - 1] != '(')
    return false;
  --p;
  while (p > 0 && is_ws(l[p - 1]))
    --p;
  return p >= 5 && std::strncmp(l + p - 5, "store", 5) == 0;
}

/* True when `\s*\+\s*(Int|U<n>|S<n>)\s*\(` follows end_digits: an indexed access. */
bool after_is_varidx(const char *l, size_t n, size_t end_digits) {
  size_t i = end_digits;
  while (i < n && is_ws(l[i]))
    ++i;
  if (i >= n || l[i] != '+')
    return false;
  ++i;
  while (i < n && is_ws(l[i]))
    ++i;
  if (i + 3 <= n && std::strncmp(l + i, "Int", 3) == 0) {
    i += 3;
  } else if (i < n && (l[i] == 'U' || l[i] == 'S')) {
    ++i;
    const size_t d = i;
    while (i < n && is_digit(l[i]))
      ++i;
    if (i == d)
      return false; /* U/S must be followed by digits */
  } else {
    return false;
  }
  while (i < n && is_ws(l[i]))
    ++i;
  return i < n && l[i] == '(';
}

/* True when any #SIM on the line is followed by an indexed access. */
bool line_has_varidx(const char *l, size_t n) {
  for (size_t p = 0; (p = find_sim(l, n, p)) != kNone; ++p) {
    size_t ed = 0;
    char nx = 0;
    if (parse_plus_slot(l, n, p + kSimLen, &ed, &nx) < 0)
      continue;
    if (after_is_varidx(l, n, ed))
      return true;
  }
  return false;
}

/* Collects all constant slots of the line: loaded ones into *loads, stored into *stores. */
void scan_line_slots(const char *l, size_t n, std::vector<long> *loads,
                     std::vector<long> *stores) {
  for (size_t p = 0; (p = find_sim(l, n, p)) != kNone; ++p) {
    size_t ed = 0;
    char nx = 0;
    const long s = parse_plus_slot(l, n, p + kSimLen, &ed, &nx);
    if (s < 0)
      continue;
    if (nx == ')' && preceded_by_load(l, p))
      loads->push_back(s);
    else if (nx == ',' && preceded_by_store(l, p))
      stores->push_back(s);
  }
}

/* Line table and function bounds come from source_parse.hh, the single implementation. */
using tc::source::CodeRange;
using tc::source::component_marker_type;
using tc::source::find_cycle_loop;
using tc::source::find_func;
using tc::source::split_lines;

/* Space out [0,len) of the line, keeping the trailing \r / \n so lines stay intact. */
void blank_line(char *l, size_t len) {
  size_t end = len;
  while (end > 0 && (l[end - 1] == '\n' || l[end - 1] == '\r'))
    --end;
  std::memset(l, ' ', end);
}

} // namespace

namespace tc::rewrite {

bool RemoveStateStore::run(std::string &text, const Log &log) const {
  if (!tc::config::Config::instance().get_bool("opt", "dce") || text.empty())
    return false;
  char *src = text.data();
  const size_t len = text.size();

  const std::vector<CodeRange> lines = split_lines(std::string_view(src, len));

  /* mode_run bounds, narrowed to the per-tick main loop: the per-tick logic all sits inside
     `while cycle < burst_target_cycle {`, and lines outside are out of scope. No loop means
     unknown shape, so nothing is rewritten. */
  const std::optional<CodeRange> fn =
      find_func(std::string_view(src, len), "def mode_run(", lines);
  if (!fn)
    return false; /* no mode_run: leave untouched */
  const std::optional<CodeRange> loop =
      find_cycle_loop(std::string_view(src, len), lines, *fn);
  if (!loop)
    return false; /* no main loop: leave untouched */

  /* One pass collects both kept (slots loaded in the loop) and candidate store lines. A load
     may follow its store, so candidates are recorded and applied after the scan, when kept is
     complete. */
  std::unordered_set<long> kept;
  struct Cand {
    size_t begin, end;
    std::vector<long> stores;
  };
  std::vector<Cand> cands;
  bool in_input_event =
      false; /* current line is inside a com_input_event segment */
  for (std::size_t i = 0; i < lines.size(); ++i) {
    /* Only lines inside the main loop body. */
    if (lines[i].begin < loop->begin || lines[i].begin >= loop->end)
      continue;
    const CodeRange &s = lines[i];
    const char *l = src + s.begin;
    const std::size_t n = s.end - s.begin;
    /* A marker line (leading whitespace allowed) updates the segment; it holds no slot
       access itself. com_input_event segments are exempt. */
    if (const std::optional<std::string_view> marker =
            component_marker_type(std::string_view(l, n))) {
      in_input_event = (*marker == "com_input_event");
      continue;
    }
    if (line_has_varidx(l, n))
      continue; /* skip indexed lines entirely */
    std::vector<long> loads, stores;
    scan_line_slots(l, n, &loads, &stores);
    for (long v : loads)
      kept.insert(v);
    if (!stores.empty() && !in_input_event)
      cands.push_back(Cand{s.begin, s.end, std::move(stores)});
  }

  /* Apply: a candidate line with any store slot not in kept is blanked, counted once. */
  long del_cnt = 0;
  for (const Cand &c : cands) {
    for (long v : c.stores) {
      if (kept.find(v) == kept.end()) {
        blank_line(src + c.begin, c.end - c.begin);
        ++del_cnt;
        break;
      }
    }
  }
  if (del_cnt <= 0)
    return false;
  log.write("dce store=" + std::to_string(del_cnt));
  return true;
}

} // namespace tc::rewrite