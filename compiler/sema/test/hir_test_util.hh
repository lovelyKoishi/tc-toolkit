/* sema/test/hir_test_util.hh - shared test-only diagnostic names for `hir_dump` and
 * `check_invariants`. Inline-only header. */
#pragma once

#include <string>

#include "../hir.hh"

namespace simplexc {
namespace sema {
namespace test {

inline const char *hkind_name(HKind k) {
  switch (k) {
  case HKind::Const:
    return "Const";
  case HKind::StrLit:
    return "StrLit";
  case HKind::Local:
    return "Local";
  case HKind::Global:
    return "Global";
  case HKind::Capture:
    return "Capture";
  case HKind::Unary:
    return "Unary";
  case HKind::Binary:
    return "Binary";
  case HKind::Cond:
    return "Cond";
  case HKind::Call:
    return "Call";
  case HKind::Member:
    return "Member";
  case HKind::Index:
    return "Index";
  case HKind::Cast:
    return "Cast";
  case HKind::ArrayLit:
    return "ArrayLit";
  case HKind::CompositeLit:
    return "CompositeLit";
  case HKind::Template:
    return "Template";
  case HKind::Block:
    return "Block";
  case HKind::VarDecl:
    return "VarDecl";
  case HKind::Assign:
    return "Assign";
  case HKind::ExprStmt:
    return "ExprStmt";
  case HKind::If:
    return "If";
  case HKind::While:
    return "While";
  case HKind::Switch:
    return "Switch";
  case HKind::Break:
    return "Break";
  case HKind::Return:
    return "Return";
  case HKind::Asm:
    return "Asm";
  }
  return "?";
}

/* Escaped string spelling, shared by the dump and the invariant errors. */
inline std::string quoted(const std::string &s) {
  static const char *hex = "0123456789abcdef";
  std::string out = "\"";
  for (const char c : s) {
    const unsigned char u = static_cast<unsigned char>(c);
    if (c == '\\') {
      out += "\\\\";
    } else if (c == '"') {
      out += "\\\"";
    } else if (c == '\n') {
      out += "\\n";
    } else if (c == '\r') {
      out += "\\r";
    } else if (c == '\t') {
      out += "\\t";
    } else if (u < 0x20 || u == 0x7f) {
      out += "\\x";
      out.push_back(hex[(u >> 4) & 0xF]);
      out.push_back(hex[u & 0xF]);
    } else {
      out.push_back(c);
    }
  }
  out += "\"";
  return out;
}

} // namespace test
} // namespace sema
} // namespace simplexc
