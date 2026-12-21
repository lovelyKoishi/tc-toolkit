/* sema/test/check_invariants.hh - test-only checker for the six HIR invariants (inline-only
 * header, included by the selftests; not on the product path). Errors are formatted
 * `inv#N: <path> -- <why>`: N is the invariant number (asserted one by one by the selftests)
 * and the path mirrors the dump tree (`funcs[0].body.kids[2]`). */
#pragma once

#include <cstddef>
#include <set>
#include <string>
#include <utility>
#include <vector>

#include "../hir.hh"
#include "hir_test_util.hh"

namespace simplexc {
namespace sema {
namespace test {

inline bool fail(std::string *err, int inv, const std::string &where,
                 const std::string &why) {
  *err = "inv#" + std::to_string(inv) + ": " + where + " -- " + why;
  return false;
}

inline std::string kid_path(const std::string &where, std::size_t i) {
  return where + ".kids[" + std::to_string(i) + "]";
}

inline std::string index_path(const std::string &where, const char *field,
                              std::size_t i) {
  return where + "." + field + "[" + std::to_string(i) + "]";
}

/* `main` and `funcs[]` are both traversed: every check must cover both, only the prefix differs. */
inline std::vector<std::pair<std::string, const HirFunc *>>
all_funcs(const Hir &hir) {
  std::vector<std::pair<std::string, const HirFunc *>> out;
  out.emplace_back("main", &hir.main);
  for (std::size_t i = 0; i < hir.funcs.size(); ++i) {
    out.emplace_back("funcs[" + std::to_string(i) + "]", &hir.funcs[i]);
  }
  return out;
}

/* Structural equality: types are not interned (`make_int` allocates a new object each call),
 * so pointer comparison is invalid. */
inline bool same_ty(const types::TypeRef &a, const types::TypeRef &b) {
  if (a == b)
    return true;
  if (a == nullptr || b == nullptr)
    return false;
  if (a->kind != b->kind || a->bits != b->bits ||
      a->is_signed != b->is_signed || a->is_bool != b->is_bool ||
      a->name != b->name) {
    return false;
  }
  if (a->fields.size() != b->fields.size())
    return false;
  for (std::size_t i = 0; i < a->fields.size(); ++i) {
    if (a->fields[i].first != b->fields[i].first)
      return false;
    if (!same_ty(a->fields[i].second, b->fields[i].second))
      return false;
  }
  return same_ty(a->elem, b->elem);
}

inline bool is_bool_ty(const types::TypeRef &ty) {
  return ty != nullptr && ty->kind == types::TypeKind::Int && ty->is_bool;
}

inline bool is_str_ty(const types::TypeRef &ty) {
  return ty != nullptr && ty->kind == types::TypeKind::Str;
}

/* Invariant 1: expressions have a value type and statements none - except VarDecl, whose `ty`
 * is the declared type (the alloca needs the width somewhere). The three signature type slots
 * (ret/params/captures) are checked here too: invariant 4 dereferences them. */
inline bool check_types_node(const HNode &n, const std::string &where,
                             std::string *err) {
  if (is_expr(n.kind)) {
    if (n.ty == nullptr) {
      return fail(err, 1, where,
                  std::string(hkind_name(n.kind)) + " has no value type");
    }
  } else if (n.kind == HKind::VarDecl) {
    if (n.ty == nullptr)
      return fail(err, 1, where, "VarDecl has no declared type");
  } else if (n.ty != nullptr) {
    return fail(err, 1, where,
                std::string("stmt ") + hkind_name(n.kind) +
                    " must not carry a value type");
  }
  for (std::size_t i = 0; i < n.kids.size(); ++i) {
    if (!check_types_node(n.kids[i], kid_path(where, i), err))
      return false;
  }
  return true;
}

inline bool check_types_func(const HirFunc &fn, const std::string &where,
                             std::string *err) {
  if (fn.ret == nullptr)
    return fail(err, 1, where, "function ret has no type");
  for (std::size_t i = 0; i < fn.params.size(); ++i) {
    if (fn.params[i].ty == nullptr) {
      return fail(err, 1, index_path(where, "params", i), "param has no type");
    }
  }
  for (std::size_t i = 0; i < fn.caps.size(); ++i) {
    if (fn.caps[i].ty == nullptr) {
      return fail(err, 1, index_path(where, "caps", i), "capture has no type");
    }
  }
  if (fn.body.kind != HKind::Block) {
    return fail(err, 1, where + ".body", "function body must be a Block");
  }
  return check_types_node(fn.body, where + ".body", err);
}

/* Invariant 2: locals resolve in scope (`VarDecl` becomes visible only after its declaration,
 * matching block scoping); globals and captures are bounds-checked against their tables. */
using ScopeStack = std::vector<std::set<std::string>>;

inline bool in_scope(const ScopeStack &scopes, const std::string &name) {
  for (auto it = scopes.rbegin(); it != scopes.rend(); ++it) {
    if (it->count(name) != 0)
      return true;
  }
  return false;
}

inline bool check_refs_node(const HNode &n, ScopeStack &scopes,
                            const HirFunc &fn, std::size_t nglobals,
                            const std::string &where, std::string *err) {
  switch (n.kind) {
  case HKind::Local:
    if (!in_scope(scopes, n.name)) {
      return fail(err, 2, where, "local " + quoted(n.name) + " not in scope");
    }
    break;
  case HKind::Global:
    if (n.global_id < 0 || static_cast<std::size_t>(n.global_id) >= nglobals) {
      return fail(err, 2, where,
                  "global index " + std::to_string(n.global_id) +
                      " out of bounds (globals=" + std::to_string(nglobals) +
                      ")");
    }
    break;
  case HKind::Capture:
    if (n.capture_index < 0 ||
        static_cast<std::size_t>(n.capture_index) >= fn.caps.size()) {
      return fail(err, 2, where,
                  "capture index " + std::to_string(n.capture_index) +
                      " out of bounds (caps=" + std::to_string(fn.caps.size()) +
                      ")");
    }
    break;
  case HKind::Block: {
    scopes.emplace_back();
    for (std::size_t i = 0; i < n.kids.size(); ++i) {
      if (!check_refs_node(n.kids[i], scopes, fn, nglobals, kid_path(where, i),
                           err)) {
        return false;
      }
    }
    scopes.pop_back();
    return true;
  }
  default:
    break;
  }
  for (std::size_t i = 0; i < n.kids.size(); ++i) {
    if (!check_refs_node(n.kids[i], scopes, fn, nglobals, kid_path(where, i),
                         err))
      return false;
  }
  /* The init sees the outer binding (`var x = x`), so the decl is inserted after its kids. */
  if (n.kind == HKind::VarDecl && !n.name.empty())
    scopes.back().insert(n.name);
  return true;
}

inline bool check_refs_func(const HirFunc &fn, std::size_t nglobals,
                            const std::string &where, std::string *err) {
  ScopeStack scopes;
  scopes.emplace_back();
  for (const HParam &p : fn.params)
    scopes.back().insert(p.name);
  for (const HCapture &c : fn.caps)
    scopes.back().insert(c.name);
  return check_refs_node(fn.body, scopes, fn, nglobals, where + ".body", err);
}

/* Invariant 3: instance index within `funcs` (a non-converged closure points at a missing
 * instance), builtin index non-negative, extern symbol index within `externs`. */
inline bool check_calls_node(const HNode &n, std::size_t nfuncs,
                             std::size_t nexterns, const std::string &where,
                             std::string *err) {
  if (n.kind == HKind::Call) {
    if (n.callee.kind == HCalleeKind::Func) {
      if (n.callee.index < 0 ||
          static_cast<std::size_t>(n.callee.index) >= nfuncs) {
        return fail(err, 3, where,
                    "callee instance funcs[" + std::to_string(n.callee.index) +
                        "] not in funcs (" + std::to_string(nfuncs) +
                        " total) -- instance closure did not converge");
      }
    } else if (n.callee.kind == HCalleeKind::Extern) {
      if (n.callee.index < 0 ||
          static_cast<std::size_t>(n.callee.index) >= nexterns) {
        return fail(err, 3, where,
                    "extern symbol externs[" + std::to_string(n.callee.index) +
                        "] not in externs (" + std::to_string(nexterns) +
                        " total)");
      }
    } else if (n.callee.index < 0) {
      return fail(err, 3, where,
                  "builtin index " + std::to_string(n.callee.index) + " < 0");
    }
  }
  for (std::size_t i = 0; i < n.kids.size(); ++i) {
    if (!check_calls_node(n.kids[i], nfuncs, nexterns, kid_path(where, i), err))
      return false;
  }
  return true;
}

/* Invariant 4: no implicit conversion, plus operand shapes.
 * Checked seams are where the reference `convert`/`unify` ran (lower.cc): unary, binary
 * (arithmetic/compare/logical), both Cond arms, both Assign sides, VarDecl init, Return value -
 * an implicit conversion there must already be a Cast node. Not checked: Call arguments (callee
 * signature) and Member/Index result types (layout table). Operand counts are checked here too,
 * since type agreement is meaningless with a wrong arity. */
inline bool expect_kids(const HNode &n, std::size_t lo, std::size_t hi,
                        const std::string &where, std::string *err) {
  if (n.kids.size() >= lo && n.kids.size() <= hi)
    return true;
  const std::string want = (lo == hi)
                               ? std::to_string(lo)
                               : std::to_string(lo) + ".." + std::to_string(hi);
  return fail(err, 4, where,
              std::string(hkind_name(n.kind)) + " has " +
                  std::to_string(n.kids.size()) + " operands, expected " +
                  want);
}

inline bool check_conv_node(const HNode &n, const types::TypeRef &ret,
                            const std::string &where, std::string *err) {
  switch (n.kind) {
  case HKind::Const:
  case HKind::StrLit:
  case HKind::Local:
  case HKind::Global:
  case HKind::Capture:
  case HKind::Break:
    if (!expect_kids(n, 0, 0, where, err))
      return false;
    break;
  /* Asm instructions are plain text, not child expressions. */
  case HKind::Asm:
    if (!expect_kids(n, 0, 0, where, err))
      return false;
    break;
  case HKind::Unary: {
    if (!expect_kids(n, 1, 1, where, err))
      return false;
    if (n.un_op == HUnOp::Not) {
      if (!is_bool_ty(n.ty))
        return fail(err, 4, where, "logical-not result type must be Bool");
    } else if (!same_ty(n.kids[0].ty, n.ty)) {
      return fail(err, 4, where,
                  "unary operand type differs from result type (implicit "
                  "conversion must already be a Cast)");
    }
    break;
  }
  case HKind::Binary: {
    if (!expect_kids(n, 2, 2, where, err))
      return false;
    switch (n.bin_op) {
    case HBinOp::LogAnd:
    case HBinOp::LogOr:
      if (!is_bool_ty(n.ty)) {
        return fail(err, 4, where, "logical op result type must be Bool");
      }
      break;
    case HBinOp::Eq:
    case HBinOp::Ne:
    case HBinOp::Lt:
    case HBinOp::Le:
    case HBinOp::Gt:
    case HBinOp::Ge:
      if (!is_bool_ty(n.ty)) {
        return fail(err, 4, where, "comparison result type must be Bool");
      }
      if (!same_ty(n.kids[0].ty, n.kids[1].ty)) {
        return fail(err, 4, where,
                    "comparison operand types differ (implicit conversion must "
                    "already be a Cast)");
      }
      break;
    case HBinOp::StrEq:
    case HBinOp::StrNe:
      /* Content comparison: both sides must be Str, not int bit patterns. */
      if (!is_bool_ty(n.ty))
        return fail(err, 4, where, "Str comparison result type must be Bool");
      if (!is_str_ty(n.kids[0].ty) || !is_str_ty(n.kids[1].ty)) {
        return fail(err, 4, where, "both Str comparison sides must be Str");
      }
      break;
    default:
      if (!same_ty(n.kids[0].ty, n.kids[1].ty) ||
          !same_ty(n.kids[0].ty, n.ty)) {
        return fail(err, 4, where,
                    "arithmetic operand types and result type differ (implicit "
                    "conversion must already be a Cast)");
      }
      break;
    }
    break;
  }
  case HKind::Cond:
    if (!expect_kids(n, 3, 3, where, err))
      return false;
    if (!same_ty(n.kids[1].ty, n.kids[2].ty) || !same_ty(n.kids[1].ty, n.ty)) {
      return fail(err, 4, where,
                  "conditional arm types and result type differ (implicit "
                  "conversion must already be a Cast)");
    }
    break;
  case HKind::Call:
    break; /* Call arity/types follow the callee signature, not checked here */
  case HKind::Member:
    if (!expect_kids(n, 1, 1, where, err))
      return false;
    break;
  case HKind::Index:
    if (!expect_kids(n, 2, 2, where, err))
      return false;
    break;
  case HKind::Cast:
    if (!expect_kids(n, 1, 1, where, err))
      return false;
    break;
  case HKind::ArrayLit:
    break; /* elements need not share a type: the first element decides */
  case HKind::CompositeLit: {
    /* kids = one init per field in declaration order (unlisted fields become zero `Const`), so
     * both the count and the per-index types must match the type's fields. */
    if (n.ty == nullptr || n.ty->kind != types::TypeKind::Struct) {
      return fail(err, 4, where, "CompositeLit type must be struct");
    }
    if (n.kids.size() != n.ty->fields.size()) {
      return fail(err, 4, where,
                  "CompositeLit has " + std::to_string(n.kids.size()) +
                      " field inits, expected " +
                      std::to_string(n.ty->fields.size()) +
                      " (fields on the type)");
    }
    for (std::size_t i = 0; i < n.kids.size(); ++i) {
      if (!same_ty(n.kids[i].ty, n.ty->fields[i].second)) {
        return fail(err, 4, kid_path(where, i),
                    "field " + quoted(n.ty->fields[i].first) +
                        " init type differs from field type");
      }
    }
    break;
  }
  case HKind::Template:
    /* Literal segments alternate with interpolations plus one extra literal, so the count is odd. */
    if (n.kids.empty() || n.kids.size() % 2 == 0) {
      return fail(err, 4, where,
                  "Template operands alternate (literal, "
                  "expr) with one extra literal; count must be odd, got " +
                      std::to_string(n.kids.size()));
    }
    for (std::size_t i = 0; i < n.kids.size(); i += 2) {
      if (n.kids[i].kind != HKind::StrLit) {
        return fail(err, 4, kid_path(where, i),
                    "Template even indices must be StrLit literals");
      }
    }
    break;
  case HKind::Block:
    break;
  case HKind::VarDecl:
    if (!expect_kids(n, 0, 1, where, err))
      return false;
    if (n.kids.size() == 1 && !same_ty(n.kids[0].ty, n.ty)) {
      return fail(err, 4, where,
                  "init type differs from variable type (implicit conversion "
                  "must already be a Cast)");
    }
    break;
  case HKind::Assign:
    if (!expect_kids(n, 2, 2, where, err))
      return false;
    /* The rhs conversion is deliberately not a Cast node: codegen's store chain already emits
     * two conversions (s_Assign's `convert` plus store_addr's) and a third from sema would be
     * wrong. So only "convertible" is required: same type, or both integers (any width/sign). */
    if (!same_ty(n.kids[0].ty, n.kids[1].ty) &&
        !(types::is_int(*n.kids[0].ty) && types::is_int(*n.kids[1].ty))) {
      return fail(err, 4, where,
                  "assign sides differ in type and are not integers (no "
                  "implicit conversion)");
    }
    break;
  case HKind::ExprStmt:
    if (!expect_kids(n, 1, 1, where, err))
      return false;
    break;
  case HKind::If:
    if (!expect_kids(n, 2, 3, where, err))
      return false;
    break;
  case HKind::While:
    if (!expect_kids(n, 2, 2, where, err))
      return false;
    break;
  case HKind::Switch: {
    if (n.kids.empty())
      return fail(err, 4, where, "Switch needs at least one case body");
    std::size_t i = 1;
    while (i < n.kids.size()) {
      if (is_expr(n.kids[i].kind))
        ++i; /* optional case value */
      if (i >= n.kids.size() || n.kids[i].kind != HKind::Block) {
        return fail(err, 4, where,
                    "each Switch case is [value expr] + Block "
                    "(a bare Block is default)");
      }
      ++i;
    }
    break;
  }
  case HKind::Return:
    if (!expect_kids(n, 0, 1, where, err))
      return false;
    if (n.kids.size() == 1 && !same_ty(n.kids[0].ty, ret)) {
      return fail(err, 4, where,
                  "return value type differs from function return type "
                  "(implicit conversion must already be a Cast)");
    }
    break;
  }
  for (std::size_t i = 0; i < n.kids.size(); ++i) {
    if (!check_conv_node(n.kids[i], ret, kid_path(where, i), err))
      return false;
  }
  return true;
}

/* Invariant 5: `line >= 1` means "has a source location" (the frontend never fills col; see span.hh). */
inline bool check_span_node(const HNode &n, const std::string &where,
                            std::string *err) {
  if (n.span.line < 1) {
    return fail(err, 5, where,
                std::string(hkind_name(n.kind)) +
                    " has no source location (line=0)");
  }
  for (std::size_t i = 0; i < n.kids.size(); ++i) {
    if (!check_span_node(n.kids[i], kid_path(where, i), err))
      return false;
  }
  return true;
}

inline bool check_invariants(const Hir &hir, std::string *err) {
  std::string scratch;
  std::string *e = (err != nullptr) ? err : &scratch;
  e->clear();
  const std::vector<std::pair<std::string, const HirFunc *>> funcs =
      all_funcs(hir);

  for (const auto &fn : funcs) {
    if (!check_types_func(*fn.second, fn.first, e))
      return false;
  }
  for (const auto &fn : funcs) {
    if (!check_refs_func(*fn.second, hir.globals.size(), fn.first, e))
      return false;
  }
  for (const auto &fn : funcs) {
    if (!check_calls_node(fn.second->body, hir.funcs.size(), hir.externs.size(),
                          fn.first + ".body", e)) {
      return false;
    }
  }
  for (const auto &fn : funcs) {
    if (!check_conv_node(fn.second->body, fn.second->ret, fn.first + ".body",
                         e))
      return false;
  }
  for (const auto &fn : funcs) {
    if (!check_span_node(fn.second->body, fn.first + ".body", e))
      return false;
  }
  std::set<std::string> keys;
  for (std::size_t i = 0; i < hir.funcs.size(); ++i) {
    const std::string &key = hir.funcs[i].key;
    if (key.empty())
      return fail(e, 6, "funcs[" + std::to_string(i) + "]",
                  "instance key is empty");
    if (!keys.insert(key).second) {
      return fail(e, 6, "funcs[" + std::to_string(i) + "]",
                  "instance key " + quoted(key) + " duplicates an earlier one");
    }
  }
  return true;
}

} // namespace test
} // namespace sema
} // namespace simplexc
