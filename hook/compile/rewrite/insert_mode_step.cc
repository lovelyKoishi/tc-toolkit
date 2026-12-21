/* insert_mode_step.cc - see insert_mode_step.hh. */
#include "insert_mode_step.hh"

#include <string>
#include <string_view>
#include <vector>

#include "config.hh"
#include "source_parse.hh"
#include "support.hh"

using tc::source::CodeRange;
using tc::source::find_func;
using tc::source::line_body;
using tc::source::split_lines;
using tc::source::starts_with;

namespace tc::rewrite {
namespace {

constexpr std::string_view kModeHead = "def mode_run(";
constexpr std::string_view kCloneHead = "def mode_step(";
constexpr std::string_view kCaseHead = "case run {";

/* Old call line (trimmed) and its replacement; kept on one line to preserve line numbers. */
constexpr std::string_view kCall = "mode_run(target_cycle)";
constexpr std::string_view kCallNew =
    "if cycle == target_cycle - 1 { mode_step(target_cycle) } else "
    "{ mode_run(target_cycle) mode_step(cycle + 1) }";

/* Command guard dropped from the clone; matches only the outer while (trailing `&& `). */
constexpr std::string_view kCmdGuard =
    "get_command(ctl_command_id) == last_command_id && ";

std::string_view trim_left(std::string_view s) {
  std::size_t i = 0;
  while (i < s.size() && (s[i] == ' ' || s[i] == '\t'))
    ++i;
  return s.substr(i);
}

std::string_view trim(std::string_view s) {
  s = trim_left(s);
  while (!s.empty() && (s.back() == ' ' || s.back() == '\t'))
    s.remove_suffix(1);
  return s;
}

/* Column-0 `}` line: ends the function body (nested blocks are indented). */
bool is_col0_close(std::string_view body) {
  return !body.empty() && body[0] == '}' && trim(body) == "}";
}

} // namespace

bool InsertModeStep::run(std::string &text, const Log &log) const {
  if (!tc::config::Config::instance().get_bool("opt", "insert_mode_step") ||
      text.empty())
    return false;

  const std::string_view src(text);
  const std::vector<CodeRange> lines = split_lines(src);

  /* mode_run must exist and mode_step must not (a duplicate def is worse than no rewrite). */
  if (!find_func(src, kModeHead, lines))
    return false;
  if (find_func(src, kCloneHead, lines))
    return false;

  /* Real mode_run extent: head line through the first column-0 `}` line (inclusive). */
  std::size_t head = lines.size();
  for (std::size_t i = 0; i < lines.size(); ++i) {
    if (starts_with(line_body(src, lines[i]), kModeHead)) {
      head = i;
      break;
    }
  }
  if (head == lines.size())
    return false;

  std::size_t close = lines.size();
  for (std::size_t i = head + 1; i < lines.size(); ++i) {
    if (is_col0_close(line_body(src, lines[i]))) {
      close = i;
      break;
    }
  }
  if (close == lines.size())
    return false;

  /* Root `case run {` block; it must come after mode_run. */
  std::size_t ci = lines.size();
  for (std::size_t i = 0; i < lines.size(); ++i) {
    if (trim(line_body(src, lines[i])) == kCaseHead) {
      ci = i;
      break;
    }
  }
  if (ci == lines.size() || ci <= close)
    return false;

  std::size_t cj = lines.size();
  for (std::size_t i = ci + 1; i < lines.size(); ++i) {
    if (trim(line_body(src, lines[i])) == "}") {
      cj = i;
      break;
    }
  }
  if (cj == lines.size())
    return false;

  /* Non-blank lines of the block: the 4-line shape (settings target, running toggles,
   * call) and the 2-line shape (ctl_target_cycle target, call) both carry the
   * `mode_run(target_cycle)` call line. */
  std::vector<std::size_t> body;
  for (std::size_t i = ci + 1; i < cj; ++i) {
    if (!trim(line_body(src, lines[i])).empty())
      body.push_back(i);
  }
  std::size_t call_idx = 0;
  if (body.size() == 4) {
    if (trim(line_body(src, lines[body[0]])) !=
            "var target_cycle = Int get_setting(sim_target_cycle)" ||
        trim(line_body(src, lines[body[1]])) !=
            "set_setting(sim_running, U64 1)" ||
        trim(line_body(src, lines[body[2]])) != kCall ||
        trim(line_body(src, lines[body[3]])) !=
            "set_setting(sim_running, U64 0)")
      return false;
    call_idx = body[2];
  } else if (body.size() == 2) {
    if (trim(line_body(src, lines[body[0]])) !=
            "var target_cycle = Int get_command(ctl_target_cycle)" ||
        trim(line_body(src, lines[body[1]])) != kCall)
      return false;
    call_idx = body[1];
  } else {
    return false;
  }

  /* Clone from the original text (before rewriting the call line), cut at the real close. */
  std::string clone(
      src.substr(lines[head].begin, lines[close].end - lines[head].begin));
  if (clone.size() < kModeHead.size() ||
      clone.compare(0, kModeHead.size(), kModeHead) != 0)
    return false;
  clone.replace(0, kModeHead.size(), kCloneHead);

  /* Drop the command guard; kept, the clone never runs while paused. */
  const std::size_t g = clone.find(kCmdGuard);
  if (g == std::string::npos)
    return false; /* unknown shape: leave untouched */
  clone.erase(g, kCmdGuard.size());

  /* Replace the call line in place with a single-line if/else, reusing indent and EOL. */
  const CodeRange &call = lines[call_idx];
  const std::string_view call_body = line_body(src, call);
  const std::size_t ind = call_body.size() - trim_left(call_body).size();
  const std::string_view whole = src.substr(call.begin, call.end - call.begin);
  const std::string_view eol = whole.substr(call_body.size());
  if (eol.empty())
    return false; /* no EOL: leave alone to avoid joining the next line */

  std::string repl;
  repl.append(call_body.substr(0, ind));
  repl.append(kCallNew);
  repl.append(eol);
  text.replace(call.begin, call.end - call.begin, repl);

  /* Append the clone after the untouched original text. */
  if (!text.empty() && text.back() != '\n')
    text.push_back('\n');
  text += clone;

  log.write("step insert=1");
  return true;
}

} // namespace tc::rewrite