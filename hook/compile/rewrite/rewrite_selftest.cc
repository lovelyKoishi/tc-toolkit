/* rewrite_selftest.cc - offline selftest for the rewrite passes (EXCLUDE_FROM_ALL, built on
 * demand).
 *
 * Runs the passes over synthetic .si text and asserts what is dropped and kept, without
 * touching the game process. Output protocol: one `FAIL <case>:<line> <expr>` per failure, a
 * summary line at the end, rc=0 when all pass. Logs stay English because the panel window has
 * no CJK glyphs.
 *
 * Covered rules (same as remove_state_store.hh): the range is the
 * `while cycle < burst_target_cycle` body, so stores outside the loop stay; com_input_event
 * segments are exempt and `// Output cache` neither marks nor resets a segment; orphan stores
 * go, loop-local reads, indexed lines and forward-referenced loads stay; dce off, no mode_run
 * or no main loop means no rewrite; blanking keeps the text length, so lines and pointers do
 * not shift.
 */
#include <cstdio>
#include <string>
#include <string_view>

#include "config.hh"
#include "remove_state_store.hh"
#include "source_parse.hh"
#include "support.hh"

namespace {

int g_fail = 0;

void check(bool ok, const char *expr, const char *case_name, int line) {
  if (ok)
    return;
  std::printf("FAIL %s:%d %s\n", case_name, line, expr);
  ++g_fail;
}

#define CHECK(cond, name) check((cond), #cond, name, __LINE__)

/* Runs RemoveStateStore once; returns (changed, result text). */
std::pair<bool, std::string> run_dce(const std::string &in, tc::Log &log) {
  std::string text(in);
  const bool changed = tc::rewrite::RemoveStateStore().run(text, log);
  return {changed, std::move(text)};
}

/* Synthetic prefix: helper (outside mode_run), the preamble, and the main loop head. */
const char *kHead =
    "def helper() None {\n"
    "    store(#SIMULATION_STATE + 80, U1 1)\n"
    "}\n"
    "def mode_run(target_cycle: Int) None {\n"
    "    store(#SIMULATION_STATE + 90, U1 1)\n"
    "    var vid = U1 0\n"
    "    while cycle < burst_target_cycle {\n";

const char *kTail =
    "    }\n"
    "    def epilogue() None {\n"
    "        store(#SIMULATION_STATE + 91, U1 1)\n"
    "    }\n"
    "}\n";

/* Main loop body: one line of each kind; the slot numbers are what the cases assert on. */
const char *kLoopBody =
    "        // 0 com_and_bit 2 111 \n"
    "        store(#SIMULATION_STATE + 1, U1 1)\n"
    "        let a = load(<U1>, #SIMULATION_STATE + 2)\n"
    "        store(#SIMULATION_STATE + 2, U1 (a))\n"
    "        store(#SIMULATION_STATE + 3, U1 1)\n"
    "        let fwd = load(<U1>, #SIMULATION_STATE + 3)\n"
    "        store(#SIMULATION_STATE + 4 + Int (x), U1 1)\n"
    "        // 33 com_input_event 32 223331064561000412 \n"
    "        store(#SIMULATION_STATE + 5, U1 1)\n"
    "        // Output cache\n"
    "        store(#SIMULATION_STATE + 6, U1 1)\n"
    "        // 5 com_constant 2 222 \n"
    "        store(#SIMULATION_STATE + 7, U1 1)\n";

std::string synth() { return std::string(kHead) + kLoopBody + kTail; }

bool has_store(const std::string &t, int slot) {
  /* The comma must be included, else " + 9" matches the prefix of " + 91". */
  const std::string needle =
      "store(#SIMULATION_STATE + " + std::to_string(slot) + ",";
  return std::string::npos != t.find(needle);
}

void case_main_loop_scope() {
  tc::Log log(1);
  const auto [changed, out] = run_dce(synth(), log);
  CHECK(changed, "case_main_loop_scope:changed");
  CHECK(out.size() == synth().size(), "case_main_loop_scope:len-invariant");
  /* Orphan store: dropped. */
  CHECK(!has_store(out, 1), "case_main_loop_scope:slot1-dropped");
  CHECK(!has_store(out, 7), "case_main_loop_scope:slot7-dropped");
  /* Read in the loop / forward-referenced load / indexed line: kept. */
  CHECK(has_store(out, 2), "case_main_loop_scope:slot2-kept");
  CHECK(has_store(out, 3), "case_main_loop_scope:slot3-kept");
  CHECK(out.find("store(#SIMULATION_STATE + 4 + Int (x)") != std::string::npos,
        "case_main_loop_scope:slot4-kept");
  /* com_input_event segment: kept, and the Output cache line after it does not reset the
   * segment. */
  CHECK(has_store(out, 5), "case_main_loop_scope:slot5-kept");
  CHECK(has_store(out, 6), "case_main_loop_scope:slot6-kept");
  /* Outside the loop (preamble / nested def) and outside mode_run: untouched. */
  CHECK(has_store(out, 80), "case_main_loop_scope:slot80-kept");
  CHECK(has_store(out, 90), "case_main_loop_scope:slot90-kept");
  CHECK(has_store(out, 91), "case_main_loop_scope:slot91-kept");
  /* Blanking keeps the line endings and the line structure. */
  CHECK(std::string::npos != out.find("\n"), "case_main_loop_scope:lines");
  CHECK(out.find("store(#SIMULATION_STATE + 1, U1 1)") == std::string::npos,
        "case_main_loop_scope:slot1-blanked");
}

void case_no_run_no_loop() {
  tc::Log log(2);
  std::string no_run = "def helper() None {\n    store(#SIMULATION_STATE + 1, U1 1)\n}\n";
  const auto [c1, o1] = run_dce(no_run, log);
  CHECK(!c1 && o1 == no_run, "case_no_run:untouched");

  std::string no_loop =
      "def mode_run(target_cycle: Int) None {\n"
      "    store(#SIMULATION_STATE + 1, U1 1)\n"
      "}\n";
  const auto [c2, o2] = run_dce(no_loop, log);
  CHECK(!c2 && o2 == no_loop, "case_no_loop:untouched");
}

void case_switch_off() {
  tc::config::Config::instance().set_bool("opt", "dce", false);
  tc::Log log(3);
  const std::string in = synth();
  const auto [changed, out] = run_dce(in, log);
  CHECK(!changed && out == in, "case_switch_off:untouched");
  tc::config::Config::instance().set_bool("opt", "dce", true);
}

/* Real com_input_event segment shape emitted by the generator (captured, slots renumbered):
 * stores in the segment stay, orphan stores after it still go. */
void case_game_shape() {
  tc::Log log(4);
  const std::string in =
      std::string(kHead) +
      "            // 33 com_input_event 32 223331064561000412 \n"
      "            if (U1 vid1334) == 1 {\n"
      "                store(#SIMULATION_STATE + 2199, (U16 ((U16 vid1012))))\n"
      "            }\n"
      "            var vid1352 = U1 0\n"
      "            let is_new_value_33 = read_index_33 != write_index_33\n"
      "            if (U1 vid1350) != 0 {\n"
      "                store(#SIMULATION_STATE + 2207, ((U64 is_new_value_33) << 40))\n"
      "                store(#SIMULATION_INPUT_EVENT + 4096, U16 (read_index_33 + 8))\n"
      "            } else {\n"
      "                store(#SIMULATION_STATE + 2207, (U64 is_new_value_33) << 40)\n"
      "            }\n"
      "            // 37 com_concatenator_2 32 4175838302645991322 \n"
      "            store(#SIMULATION_STATE + 9, U1 1)\n" +
      std::string(kTail);
  const auto [changed, out] = run_dce(in, log);
  CHECK(changed, "case_game_shape:changed");
  CHECK(has_store(out, 2199), "case_game_shape:slot2199-kept");
  CHECK(has_store(out, 2207), "case_game_shape:slot2207-kept");
  CHECK(!has_store(out, 9), "case_game_shape:slot9-dropped");
  CHECK(out.size() == in.size(), "case_game_shape:len-invariant");
}

void case_crlf() {
  tc::Log log(5);
  const std::string in =
      "def mode_run(target_cycle: Int) None {\r\n"
      "    while cycle < burst_target_cycle {\r\n"
      "        // 33 com_input_event 32 1 \r\n"
      "        store(#SIMULATION_STATE + 3, U1 1)\r\n"
      "        // 1 com_and_bit 2 9 \r\n"
      "        store(#SIMULATION_STATE + 4, U1 1)\r\n"
      "    }\r\n"
      "}\r\n";
  const auto [changed, out] = run_dce(in, log);
  CHECK(changed, "case_crlf:changed");
  CHECK(has_store(out, 3), "case_crlf:slot3-kept");
  CHECK(!has_store(out, 4), "case_crlf:slot4-dropped");
  CHECK(out.find("\r\n") != std::string::npos && out.size() == in.size(),
        "case_crlf:ending-invariant");
}

void case_markers() {
  using tc::source::component_marker_type;
  CHECK(component_marker_type("// 33 com_input_event 32 223331064561000412 ")
            .value_or("") == "com_input_event",
        "case_markers:plain");
  CHECK(component_marker_type("            // 0 com_none 2 0").value_or("") ==
            "com_none",
        "case_markers:indented");
  CHECK(component_marker_type("// 347 com_delay_line_bit 2 LATE -8834655599053309982")
            .value_or("") == "com_delay_line_bit",
        "case_markers:late-tag");
  CHECK(component_marker_type("// Output cache") == std::nullopt,
        "case_markers:output-cache");
  CHECK(component_marker_type("store(#SIMULATION_STATE + 1, U1 1)") ==
            std::nullopt,
        "case_markers:code-line");
  CHECK(component_marker_type("//comment 5 com_x 1") == std::nullopt,
        "case_markers:no-space");
  CHECK(component_marker_type("// 12 com") == std::nullopt,
        "case_markers:no-type");
  CHECK(component_marker_type("// 12 not_com 1") == std::nullopt,
        "case_markers:not-com-prefix");
  CHECK(component_marker_type("//com_input_event 32 1") == std::nullopt,
        "case_markers:no-id");
}

void case_cycle_loop() {
  using tc::source::CodeRange;
  using tc::source::find_cycle_loop;
  using tc::source::split_lines;
  const std::string src = synth();
  const std::vector<CodeRange> lines = split_lines(src);

  /* With a loop: the range covers the body and excludes the preamble and epilogue. */
  const std::optional<CodeRange> loop = [&] {
    const std::optional<CodeRange> fn =
        tc::source::find_func(src, "def mode_run(", lines);
    return fn ? find_cycle_loop(src, lines, *fn) : std::nullopt;
  }();
  CHECK(loop.has_value(), "case_cycle_loop:found");
  if (loop) {
    CHECK(src.compare(loop->begin + 4, 5, "while") == 0,
          "case_cycle_loop:head");
    const std::size_t body = src.find("store(#SIMULATION_STATE + 1");
    const std::size_t epilogue = src.find("store(#SIMULATION_STATE + 91");
    CHECK(body != std::string::npos && epilogue != std::string::npos,
          "case_cycle_loop:anchors");
    CHECK(loop->begin <= body && loop->end > body,
          "case_cycle_loop:covers-body");
    CHECK(loop->end <= epilogue, "case_cycle_loop:excludes-epilogue");
  }

  /* No `{` on the head line, unclosed brace, or no loop in the function: nullopt. */
  const auto find_in = [&](const std::string &s) {
    const std::vector<CodeRange> ls = split_lines(s);
    const std::optional<CodeRange> fn = tc::source::find_func(s, "def mode_run(", ls);
    return fn ? find_cycle_loop(s, ls, *fn) : std::nullopt;
  };
  CHECK(!find_in("def mode_run() None {\n    while cycle < burst_target_cycle\n}\n")
             .has_value(),
        "case_cycle_loop:no-brace");
  CHECK(!find_in("def mode_run() None {\n    while cycle < burst_target_cycle {\n")
             .has_value(),
        "case_cycle_loop:unterminated");
  CHECK(!find_in("def helper() None {\n}\n").has_value(),
        "case_cycle_loop:no-mode-run");
  /* A longer name with the same prefix does not count. */
  CHECK(!find_in("def mode_run() None {\n    while cycle < burst_target_cycle_x {\n    }\n}\n")
             .has_value(),
        "case_cycle_loop:prefix-collision");
  /* A nested while of the same shape is fine: counting starts at the first loop head. */
  CHECK(find_in(
            "def mode_run() None {\n    while cycle < burst_target_cycle {\n"
            "        while cycle < burst_target_cycle {\n        }\n    }\n}\n")
            .has_value(),
        "case_cycle_loop:nested");
}

} // namespace

/* File mode: run RemoveStateStore over a captured .si and print the blanked line numbers
 * (1-based), for diffing against captured game sources.
 *   rewrite_selftest <file.si>
 */
int file_mode(int argc, char **argv) {
  if (argc != 2) {
    std::printf("usage: rewrite_selftest [file.si]\n");
    return 0;
  }
  std::FILE *f = std::fopen(argv[1], "rb");
  if (f == nullptr) {
    std::printf("FAIL open:%s\n", argv[1]);
    return 1;
  }
  std::string text;
  char buf[4096];
  std::size_t got = 0;
  while ((got = std::fread(buf, 1, sizeof(buf), f)) > 0)
    text.append(buf, got);
  std::fclose(f);

  tc::Log log(99);
  const std::string before = text;
  const bool changed = tc::rewrite::RemoveStateStore().run(text, log);
  std::printf("changed=%d\n", changed ? 1 : 0);
  if (changed && text.size() != before.size()) {
    std::printf("FAIL file-mode:len-invariant\n");
    return 1;
  }
  if (!changed)
    return 0;
  /* Blanked line: began with store( in the input and is all whitespace in the output. */
  int blanked = 0;
  std::size_t pos = 0;
  int lineno = 1;
  while (pos < before.size()) {
    const std::size_t nl = before.find('\n', pos);
    const std::size_t end = (nl == std::string::npos) ? before.size() : nl;
    const std::size_t len = end - pos;
    std::size_t p = 0;
    while (p < len && (before[pos + p] == ' ' || before[pos + p] == '\t'))
      ++p;
    const bool was_store = len - p >= 5 && before.compare(pos + p, 5, "store") == 0;
    bool blank = true;
    for (std::size_t i = pos; i < end && blank; ++i) {
      const char c = text[i];
      if (c != ' ' && c != '\t' && c != '\r')
        blank = false;
    }
    if (was_store && blank) {
      std::printf("blanked line %d\n", lineno);
      ++blanked;
    }
    pos = (nl == std::string::npos) ? before.size() : nl + 1;
    ++lineno;
  }
  std::printf("blanked=%d\n", blanked);
  return 0;
}

int main(int argc, char **argv) {
  /* Enable dce first: passes read the Config singleton and an explicit set wins over ini/env. */
  tc::config::Config::instance().set_bool("opt", "dce", true);

  if (argc == 2 && argv[1][0] != '-')
    return file_mode(argc, argv);

  case_markers();
  case_cycle_loop();
  case_main_loop_scope();
  case_game_shape();
  case_no_run_no_loop();
  case_crlf();
  case_switch_off();

  std::printf("rewrite_selftest fail=%d\n", g_fail);
  return g_fail ? 1 : 0;
}
