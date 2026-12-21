/* compiler/diag/errors.hh - compile-time error taxonomy and diagnostics.
 *
 * Shared base for frontend/sema/codegen: the frontend throws
 * CompileError{UserSource, Parse/Lex, ...}, sema/codegen throw their own stage, and the
 * shell dispatches on ErrKind. Living in compiler/diag keeps frontend and sema from
 * including each other.
 *
 * Unsupported/CompileFail are legacy types still used by shell and CLI catch sites; new
 * code throws CompileError only.
 */
#pragma once

#include <cstddef>
#include <cstring>
#include <stdexcept>
#include <string>
#include <utility>

#include "span.hh"

namespace simplexc {
namespace diag {

/* Two separate error types: Unsupported = unimplemented or undefined construct (carries a
 * source line), CompileFail = internal failure or environment problem. The shell
 * dispatches on ErrKind, so do not merge them here. */
class Unsupported : public std::runtime_error {
public:
  Unsupported(const std::string &msg, int line)
      : std::runtime_error(msg), line_(line) {}
  int line() const { return line_; }

private:
  int line_;
};

class CompileFail : public std::runtime_error {
public:
  explicit CompileFail(const std::string &msg) : std::runtime_error(msg) {}
};

struct Diagnostic {
  int line = 0;
  std::string msg;
};

/* CompileError carries three axes: responsibility, stage and span.
 *   - responsibility: unrecognized construct = Unimplemented; inconsistent behavior or
 *     failed internal assertion = OurBug; syntax/type error = UserSource.
 *   - Do not mix Unsupported and CompileError in one function; old functions keep
 *     Unsupported, new ones throw CompileError only.
 *   - Never collapse to just the category name across the C boundary (catch(...) ->
 *     InternalError is forbidden).
 *
 * Derives from std::runtime_error because what() is what checks and the shell print;
 * detail is the human-readable form. */
enum class Responsibility { UserSource, Unimplemented, OurBug };
enum class Stage { Lex, Parse, Sema, Codegen, Assemble, Shell };

inline const char *responsibility_name(Responsibility r) {
  switch (r) {
  case Responsibility::UserSource:
    return "UserError";
  case Responsibility::Unimplemented:
    return "Unimplemented";
  case Responsibility::OurBug:
    return "OurBug";
  }
  return "?";
}

inline const char *stage_name(Stage s) {
  switch (s) {
  case Stage::Lex:
    return "lex";
  case Stage::Parse:
    return "parse";
  case Stage::Sema:
    return "sema";
  case Stage::Codegen:
    return "codegen";
  case Stage::Assemble:
    return "assemble";
  case Stage::Shell:
    return "shell";
  }
  return "?";
}

struct CompileError : std::runtime_error {
  CompileError(Responsibility r, Stage s, Span sp, std::string d)
      : std::runtime_error(make_message(r, s, sp, d)), resp(r), stage(s),
        span(sp), detail(std::move(d)) {}

  Responsibility resp;
  Stage stage;
  Span span;
  std::string detail;

private:
  /* Human-readable form: "sema/UserError line N: detail". what() is the only thing
   * checks, the shell and hook.log print, so all three axes are folded in here. */
  static std::string make_message(Responsibility r, Stage s, Span sp,
                                  const std::string &d) {
    std::string out = std::string(stage_name(s)) + "/" + responsibility_name(r);
    if (sp.line > 0)
      out += " line " + std::to_string(sp.line);
    return out + ": " + d;
  }
};

} // namespace diag
} // namespace simplexc
