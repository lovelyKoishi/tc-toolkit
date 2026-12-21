/* codegen/codegen_ctx.hh - per-function codegen state: value `V`, name binding
 * `Binding`, per-function context `FnCtx`.
 *
 * A binding holds no `DefStmt`: calling a def by name is already `Call{FnId}`, so
 * a binding is only an addressable local/capture or a compile-time constant.
 * `Capture` nodes carry just an index, so captures are bound by position too:
 * `HirFunc.caps` order = closure environment slot order = `FnCtx.captures` order.
 * Contexts form a stack because body emission is recursive (emitting a body can
 * discover a new instance that must be emitted immediately) and an inner
 * builder/blocks/scopes would clobber the outer ones.
 */
#pragma once

#include "../sema/types.hh"

#include <llvm-c/Core.h>

#include <cstdint>
#include <map>
#include <optional>
#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace codegen {

/* Lowering result of an expression: i64 bit pattern (or struct aggregate / raw
 * pointer) + type + optional bit-pattern constant. `c` is set only for
 * `HKind::Const` nodes (already folded and truncated to `ty` by sema);
 * instruction values always leave it `nullopt`. */
struct V {
  LLVMValueRef ll = nullptr;
  sema::types::TypeRef ty;
  std::optional<uint64_t> c;

  static V instr(LLVMValueRef v, sema::types::TypeRef t) {
    return V{v, std::move(t), std::nullopt};
  }
  static V konst(sema::types::TypeRef t, uint64_t c) {
    return V{nullptr, std::move(t), c};
  }
};

/* What a name is bound to in the current function's scope table. `Local` /
 * `Capture` have an address, `Const` only a value. Captures are also stored by
 * index in `FnCtx.captures` for `HKind::Capture`; both entries point at the same
 * alloca. */
struct Binding {
  enum class Kind { Local, Capture, Const } kind = Kind::Local;
  LLVMValueRef ptr = nullptr;
  sema::types::TypeRef ty;
  std::optional<V> value;

  static Binding local(LLVMValueRef p, sema::types::TypeRef t) {
    Binding b;
    b.kind = Kind::Local;
    b.ptr = p;
    b.ty = std::move(t);
    return b;
  }
  static Binding capture(LLVMValueRef p, sema::types::TypeRef t) {
    Binding b;
    b.kind = Kind::Capture;
    b.ptr = p;
    b.ty = std::move(t);
    return b;
  }
  static Binding constant(V v) {
    Binding b;
    b.kind = Kind::Const;
    b.value = std::move(v);
    return b;
  }
};

/* One lexical scope; outer first, inner last. `Codegen::lookup` scans backwards. */
using Scope = std::map<std::string, Binding>;

struct FnCtx {
  LLVMBuilderRef bd = nullptr;
  LLVMValueRef fnref = nullptr;
  sema::types::TypeRef ret_ty;
  LLVMBasicBlockRef block = nullptr;
  LLVMBasicBlockRef entry = nullptr;
  /* Section anchors already built for this function: page base -> anchor pointer
   * (`Codegen::anchor_for`). Constant addresses bucketed by 4 KB so the in-bucket
   * offset stays below 4096 and folds into the `ldr/str` immediate. */
  std::map<uint64_t, LLVMValueRef> anchors;
  std::vector<Scope> scopes;
  std::vector<std::pair<std::string, LLVMBasicBlockRef>>
      breaks; /* label (empty = unlabeled) -> exit block */
  /* `HirFunc.caps` bound in order after the parameters; `HKind::Capture` indexes it. */
  std::vector<Binding> captures;
  std::string name;
  /* True if this context is an instance of a top-level def: nested def product
   * names are `owner + "$" + ...`, where owner is the enclosing top-level def
   * instance name or `closure`. The program root, prefix functions and inline
   * helpers are not def instances. */
  bool is_top_def = false;
  /* Debug info: this function's DISubprogram (`set_loc`'s scope) and current line.
   * Both stay empty/0 with debug info off; `dbg_line` lets inline helpers inherit
   * the call-site line instead of a made-up line number. */
  LLVMMetadataRef dbg_scope = nullptr;
  int dbg_line = 0;
  const FnCtx *parent = nullptr;
};

} // namespace codegen
} // namespace simplexc
