/* source_gate.cc - see source_gate.hh. */
#include "source_gate.hh"

#include <atomic>
#include <cstddef>
#include <optional>
#include <vector>

#include "config.hh"
#include "source_parse.hh"

namespace tc::source {
namespace {

std::atomic<int> g_forced_ref{0};

/* Loop header of the level-test shell; the generator always emits this line
 * (indentation may vary). */
constexpr std::string_view kCycleLoop = "while cycle < burst_target_cycle";

bool is_space(char c) {
  return c == ' ' || c == '\t' || c == '\r' || c == '\n';
}

/* Skips whitespace and // line comments, returns the start of the next code. */
std::size_t skip_blank_and_comments(std::string_view s, std::size_t p) {
  for (;;) {
    while (p < s.size() && is_space(s[p]))
      ++p;
    if (p + 1 < s.size() && s[p] == '/' && s[p + 1] == '/') {
      const std::size_t nl = s.find('\n', p);
      p = (nl == std::string_view::npos) ? s.size() : nl + 1;
      continue;
    }
    return p;
  }
}

/* `open` points at '{'; returns the matching '}', or npos if unbalanced.
 * Decision points in generated source are short blocks, so braces only appear
 * at statement level. */
std::size_t match_brace(std::string_view s, std::size_t open) {
  int depth = 0;
  for (std::size_t i = open; i < s.size(); ++i) {
    if (s[i] == '{') {
      ++depth;
    } else if (s[i] == '}' && --depth == 0) {
      return i;
    }
  }
  return std::string_view::npos;
}

/* True when position `p` starts `if in_scope("<name>")` (also accepts `#if`,
 * and either quote style). */
bool is_scope_if(std::string_view s, std::size_t p, std::string_view name) {
  if (p < s.size() && s[p] == '#')
    ++p;
  constexpr std::string_view kIf = "if in_scope(";
  if (p > s.size() || s.substr(p, kIf.size()) != kIf)
    return false;
  p += kIf.size();
  if (p >= s.size() || (s[p] != '"' && s[p] != '\''))
    return false;
  const char quote = s[p++];
  if (s.substr(p, name.size()) != name)
    return false;
  p += name.size();
  return p < s.size() && s[p] == quote;
}

/* True when the body of `def <head>` holds a real statement (only whitespace
 * and // comments means empty). Head not found -> false; unbalanced braces ->
 * true (conservative: send doubtful source back to ref). */
bool has_real_body(std::string_view src, std::string_view head) {
  std::size_t at = src.find(head);
  if (at == std::string_view::npos)
    return false;
  while (at != std::string_view::npos) {
    const std::size_t open = src.find('{', at + head.size());
    if (open == std::string_view::npos)
      return true;
    const std::size_t close = match_brace(src, open);
    if (close == std::string_view::npos)
      return true;
    for (std::size_t k = open + 1; k < close;) {
      if (is_space(src[k])) {
        ++k;
        continue;
      }
      if (src[k] == '/' && k + 1 < close && src[k + 1] == '/') {
        const std::size_t nl = src.find('\n', k);
        k = (nl == std::string_view::npos || nl > close) ? close : nl + 1;
        continue;
      }
      return true;
    }
    at = src.find(head, close + 1);
  }
  return false;
}

} // namespace

SourceFacts inspect_source(std::string_view src) {
  SourceFacts f;
  const std::vector<CodeRange> lines = split_lines(src);
  const std::optional<CodeRange> fn = find_func(src, "def mode_run(", lines);
  if (!fn)
    return f;
  f.has_mode_run = true;

  const std::string_view fn_src = src.substr(fn->begin, fn->end - fn->begin);
  const std::size_t loop = fn_src.find(kCycleLoop);
  if (loop == std::string_view::npos)
    return f;
  const std::size_t open = fn_src.find('{', loop);
  const std::size_t close = (open == std::string_view::npos)
                                ? std::string_view::npos
                                : match_brace(fn_src, open);
  if (close == std::string_view::npos)
    return f;
  f.has_cycle_loop = true;
  const std::string_view body = fn_src.substr(open + 1, close - open - 1);

  /* Loop head: the first statement is a get_input block that really calls
   * get_input. */
  {
    const std::size_t p = skip_blank_and_comments(body, 0);
    if (is_scope_if(body, p, "get_input")) {
      const std::size_t b = body.find('{', p);
      const std::size_t e = (b == std::string_view::npos)
                                ? std::string_view::npos
                                : match_brace(body, b);
      if (b != std::string_view::npos && e != std::string_view::npos &&
          body.substr(b + 1, e - b - 1).find("get_input(") !=
              std::string_view::npos) {
        f.has_level_prologue = true;
      }
    }
  }

  /* Loop tail: an in_scope("check_output") block before the last `cycle += 1`. */
  {
    const std::size_t inc = body.rfind("cycle += 1");
    if (inc != std::string_view::npos) {
      std::size_t q = body.rfind("in_scope(\"check_output\")", inc);
      const std::size_t q2 = body.rfind("in_scope('check_output')", inc);
      if (q2 != std::string_view::npos &&
          (q == std::string_view::npos || q2 > q))
        q = q2;
      if (q != std::string_view::npos) {
        const std::size_t b = body.find('{', q);
        const std::size_t e = (b == std::string_view::npos)
                                  ? std::string_view::npos
                                  : match_brace(body, b);
        if (b != std::string_view::npos && e != std::string_view::npos &&
            e < inc) {
          const std::string_view blk = body.substr(b + 1, e - b - 1);
          if (blk.find("check_output(") != std::string_view::npos &&
              blk.find("handle_test_result(") != std::string_view::npos)
            f.has_level_epilogue = true;
        }
      }
    }
  }

  /* Switched variant: guards inside the loop and the matching level function is
   * not an empty stub. com_level_input_switched / com_level_output_switched in
   * the sandbox carry the same guards, but run_sim only gives them empty
   * stubs, so the body being empty or not tells them apart. */
  {
    const bool guard_get =
        body.find("in_scope(\"get_input_switched\")") !=
            std::string_view::npos ||
        body.find("in_scope('get_input_switched')") != std::string_view::npos;
    const bool guard_check = body.find("in_scope(\"check_output_switched\")") !=
                                 std::string_view::npos ||
                             body.find("in_scope('check_output_switched')") !=
                                 std::string_view::npos;
    f.has_switched_level =
        (guard_get && has_real_body(src, "def get_input_switched(")) ||
        (guard_check && has_real_body(src, "def check_output_switched("));
  }

  return f;
}

GateDecision gate_source(std::string_view src) {
  const SourceFacts f = inspect_source(src);
  if (!f.has_mode_run)
    return {false, "no_mode_run"};
  if ((f.has_level_prologue && f.has_level_epilogue) || f.has_switched_level)
    return {false, "level"};
  return {true, "ok"};
}

BackendChoice choose_backend(std::string_view src, bool compiler_on) {
  BackendChoice c;
  c.use_ours = compiler_on;
  c.reason = compiler_on ? "ok" : "off";
  if (!compiler_on)
    return c;

  const bool sandbox_only =
      tc::config::Config::instance().get_bool("core", "sandbox_only");
  c.gate_active = sandbox_only;
  if (sandbox_only) {
    const GateDecision d = gate_source(src);
    c.use_ours = d.use_ours;
    c.gated = !d.use_ours;
    c.reason = d.reason;
  }
  return c;
}

void note_gate_decision(bool forced_ref) {
  g_forced_ref.store(forced_ref ? 1 : 0, std::memory_order_release);
}

bool last_gate_forced_ref() {
  return g_forced_ref.load(std::memory_order_acquire) != 0;
}

} // namespace tc::source