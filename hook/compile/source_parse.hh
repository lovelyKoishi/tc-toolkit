/* source_parse.hh - shared parsing helpers for .si source text (cross-platform,
 * pure functions, no state).
 *
 * This layer only locates things: line table, function bounds, loop bounds,
 * component table. Rewriting stays in the passes.
 */
#pragma once

#include <cstddef>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace tc::source {

/* The only range type in the parse layer: half-open byte range `[begin, end)`.
 * Line ranges include the terminator (`\r\n` is inside `end`); a function body
 * runs from the head line's start to the start of the next line beginning with
 * `def` (or EOF); match results use the same type. */
struct CodeRange {
  std::size_t begin = 0;
  std::size_t end = 0;
};

/* Split on '\n' (a final line without '\n' still counts). Empty text gives an
 * empty table. */
std::vector<CodeRange> split_lines(std::string_view src);

/* Prefix match at the line start (no trimming: callers want line-start
 * semantics). */
bool starts_with(std::string_view line, std::string_view lit);

/* Visible line content without the trailing \r / \n, for further checks. */
std::string_view line_body(std::string_view src, const CodeRange &l);

/* Byte range of a function body: begin = start of the line beginning with `head`
 * (e.g. `def mode_run(`), end = start of the first following line beginning
 * with `def` (or EOF). nullopt when not found. */
std::optional<CodeRange> find_func(std::string_view src, std::string_view head,
                                   const std::vector<CodeRange> &lines);

/* Component marker line: after leading whitespace it looks like
 * `// <digits> com_<type> ...`. Returns the type token (e.g. "com_input_event",
 * pointing into the line's memory, lifetime tied to the source text); nullopt
 * for any other shape (e.g. `// Output cache`, ordinary code lines). Ownership
 * rule: a line belongs to the segment of the nearest preceding marker line. The
 * generator emits one marker per component at the line start (leading
 * whitespace allowed), which all passes rely on. */
std::optional<std::string_view> component_marker_type(std::string_view line);

/* The per-tick main loop inside mode_run: within the func range, from the line
 * whose start (leading whitespace allowed) matches
 * `while cycle < burst_target_cycle` to the end of its brace-matched closing
 * line (terminator included). Matching counts `{`/`}` per line and skips
 * comment-only lines. Missing header, header without `{`, or unbalanced inside
 * the func -> nullopt (callers treat the shape as unrecognized and change
 * nothing). */
std::optional<CodeRange> find_cycle_loop(std::string_view src,
                                         const std::vector<CodeRange> &lines,
                                         const CodeRange &func);

/* One memory component: `const #DATA_<id> = Ptr <addr> // ... c_alloc(<size>) ...`
 *   - `name` includes the prefix (e.g. `#DATA_3056101153742373305`), usable
 *     directly against the spelling used in stores;
 *   - `size` 0 means no `c_alloc(<n>)` could be parsed out of the comment
 *     (unrecognized shape, no guessing). */
struct DataComponent {
  std::string name;
  unsigned long long addr = 0;
  unsigned long long size = 0;
  std::size_t line = 0; /* 0-based line of the declaration, for diagnostics */
};

/* Scans the whole text for `const #DATA_<id> ... = Ptr <addr>`; the size comes
 * from `c_alloc(<n>)` on the same line. Other arenas such as `#RESET_DATA_` /
 * `#SETTINGS_` do not start with the full string `const #DATA_` and are
 * naturally excluded. */
std::vector<DataComponent> scan_data_components(std::string_view src);

} // namespace tc::source