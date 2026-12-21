/* sema/hir.hh - HIR: the desugared AST projection sema produces and codegen
 * consumes: desugared, casts explicit, references resolved. Sugar (`#if`,
 * `const #`, `let`/`var`, in-body `def`s) is gone before sema runs.
 *
 * Shape decisions (all forced by value semantics):
 *   1. one `HNode` struct plus a `HKind` tag: copyable, no inheritance, no virtuals,
 *      subtrees in `std::vector<HNode>`, so dumps, self-checks and invariant checks
 *      never deal with ownership;
 *   2. expression nodes carry a non-null `ty`, statements a null one; the only
 *      exception is `VarDecl`, whose `ty` is the declared variable's type so codegen
 *      knows the alloca width. Do not extend that exception;
 *   3. references are resolved ids (locals stay by name so alloca order and naming do
 *      not change), no pointers and no source spellings;
 *   4. payload fields exist only where they carry semantics (`label` is the one
 *      addition, see While/Break);
 *   5. a synthesized `Block` wrapping a single `If` must not share that `If`'s line:
 *      codegen reads "single-kid If block on the same line" as a sema-synthesized
 *      `elif` and flattens it (`is_elif_wrapper` in codegen.cc), which is semantically
 *      equivalent but changes the output shape.
 *
 * Invariants: 1) expression nodes have a non-null `ty`, statements a null one
 * (`VarDecl` excepted), `HirFunc.ret` non-null, `body` a Block; 2) `Local` names a
 * declaration in scope, `Global` / `Capture` indices are in range; 3) every
 * `Call{Func}` callee is already in `funcs`; 4) no implicit conversions: width,
 * signedness and kind changes are already `Cast` nodes; 5) every node has a span
 * (`line >= 1`; `col` is never filled, see `compiler/diag/span.hh`); 6) `funcs[].key`
 * is unique.
 */
#pragma once

#include <cstddef>
#include <cstdint>
#include <optional>
#include <string>
#include <vector>

#include "diag/span.hh"
#include "types.hh"

namespace simplexc {
namespace sema {

/* Node kinds: the first 15 are expressions (they have a value), the last 9 are
 * statements. `is_expr` splits on that order. */
enum class HKind {
  // expressions
  Const,
  StrLit,
  Local,
  Global,
  Capture,
  Unary,
  Binary,
  Cond,
  Call,
  Member,
  Index,
  Cast,
  ArrayLit,
  CompositeLit,
  Template,
  // statements
  Block,
  VarDecl,
  Assign,
  ExprStmt,
  If,
  While,
  Switch,
  Break,
  Return,
  Asm,
};

/* Expression / statement split; invariant 1 rests on this predicate. */
inline bool is_expr(HKind k) {
  switch (k) {
  case HKind::Const:
  case HKind::StrLit:
  case HKind::Local:
  case HKind::Global:
  case HKind::Capture:
  case HKind::Unary:
  case HKind::Binary:
  case HKind::Cond:
  case HKind::Call:
  case HKind::Member:
  case HKind::Index:
  case HKind::Cast:
  case HKind::ArrayLit:
  case HKind::CompositeLit:
  case HKind::Template:
    return true;
  case HKind::Block:
  case HKind::VarDecl:
  case HKind::Assign:
  case HKind::ExprStmt:
  case HKind::If:
  case HKind::While:
  case HKind::Switch:
  case HKind::Break:
  case HKind::Return:
  case HKind::Asm:
    return false;
  }
  return false;
}

/* Unary: source `+x` is the identity and is dropped in sema, so only three are
 * left. `Not` is logical not (Bool result; operands are true when non-zero, see
 * `as_cond` in `lower.cc`). */
enum class HUnOp { Neg, Not, BitNot };

/* Binary: arithmetic / bit ops / shifts, comparisons, short-circuit logic and
 * byte-wise content comparison.
 *
 * `StrEq` / `StrNe` are `Str` `==` / `!=`: not a flavor of `Eq` but its own
 * semantics (`__simplexc_streq(ptr, ptr, n)`, length first then byte-wise). Keeping
 * them separate keeps "compare by content" in the HIR, so codegen need not infer it
 * from operand types. `Str` has no `<` op because ordering strings is an error. */
enum class HBinOp {
  Add,
  Sub,
  Mul,
  Div,
  Rem,
  BitAnd,
  BitOr,
  BitXor,
  Shl,
  Shr,
  Eq,
  Ne,
  Lt,
  Le,
  Gt,
  Ge,
  StrEq,
  StrNe,
  LogAnd,
  LogOr,
};

/* `Cast` kinds: narrowing, sign extension, zero extension, pointer to int, int to
 * pointer, and `Raw` - a bit reinterpretation that only relabels the type (int
 * pointers, enums). */
enum class HCastKind { Trunc, Sext, Zext, PtrToInt, IntToPtr, Raw };

/* `Call` callee: instance index, builtin id or extern index. `Func` indexes
 * `Hir.funcs`; `Builtin` ids belong to the sema builtin table and are only known to be
 * non-negative here; `Extern` indexes `Hir.externs` (`kernel32.'Sleep'(...)` calls an
 * undefined symbol the assembler stubs out). */
enum class HCalleeKind { Func, Builtin, Extern };

struct HCallee {
  HCalleeKind kind = HCalleeKind::Func;
  int index = -1;
};

/* `kids` shapes (each kind uses only its own):
 *   0: Const / StrLit / Local / Global / Capture / Break
 *   1: Unary / Cast / Member / ExprStmt (Member: the object)
 *   2: Binary / Index / Assign / While (Assign: lhs, rhs; While: cond, block)
 *   3: Cond (cond, then, else)
 *   2 or 3: If (cond, then block[, else block])
 *   0 or 1: VarDecl / Return (init / return value)
 *     VarDecl with 0 kids is an initializer-less declaration (slot first, assignment
 *     later). Source never produces it; it is an HIR rewriting extension (e.g.
 *     `x = c ? a : b` -> `var x; if ...`), valid only while every arm assigns before
 *     any use.
 *   Block / ArrayLit: statements / elements in order
 *   CompositeLit: one kid per field in declaration order, omitted fields as zero
 *     `Const`, so kids.size() == field count. Source writing order is the evaluation
 *     order, which sema guarantees; the HIR only describes the shape.
 *   Call: args in order (the callee is not a kid)
 *   Template: literals and interpolations alternate - even kids are StrLit segments
 *     (may be empty), odd ones are expressions. There is one more literal than
 *     interpolation, so the kid count is odd (2n + 1); the trailing segment cannot be
 *     omitted.
 *   Switch: body, then per case `[value]? Block`: a value before a Block is
 *     `case value:`, a bare Block is `default:`; value cases come first and default
 *     runs after all of them.
 */
/* One split `asm` instruction (splitting happens in sema). `line` is the source
 * line of the instruction, so failures report it rather than the block start.
 * Operands keep their `$` prefix so codegen can tell a local slot (`$result`) from a
 * hardware register name. */
struct HAsmInst {
  std::string mnemonic;
  std::vector<std::string> ops;
  int line = 0;
};

struct HNode {
  HKind kind = HKind::Const;
  diag::Span span;
  types::TypeRef
      ty; /* expression: value type; statement: null (VarDecl: declared type) */

  /* Const: folded bit pattern, already truncated to `ty`. Integers only; strings,
     * arrays and aggregates have no meaningful bit pattern and use `const_id`. */
  uint64_t const_bits = 0;
  /* Const: identity of a non-integer constant (index into `Hir.consts`), so one
   * declaration referenced N times stays a single object instead of N private globals.
   * Integers leave it at -1: their pattern is in `const_bits`. */
  int const_id = -1;
  /* Local / VarDecl: local name (no slot numbering; dumps and source match). */
  std::string name;
  /* While / Break: loop label (`break run_sim`); empty means unlabeled. */
  std::string label;
  /* Codegen annotation (`opt/hot_cycle`): this subtree belongs to the per-tick cycle
   * loop of `mode_run`. Only used to attach `!annotation !{!"tc.hotcycle"}` to IR
   * instructions; no semantic effect and ignored by structural equality. */
  bool hot_cycle = false;

  HUnOp un_op = HUnOp::Neg;
  HBinOp bin_op = HBinOp::Add;
  HCastKind cast_kind = HCastKind::Raw;
  HCallee callee; /* Call */

  int string_id = -1; /* StrLit: index into `Hir.strings` */
  int global_id = -1; /* Global: index into `Hir.globals` */
  int capture_index =
      -1;               /* Capture: which capture (index into `HirFunc.caps`) */
  int field_index = -1; /* Member: field number in declaration order */
  int offset = -1; /* Member: field byte offset (layout is fixed in sema) */

  /* Asm: split instructions (non-x86_64 blocks produce no node at all). */
  std::vector<HAsmInst> asm_insts;

  std::vector<HNode> kids;
};

/* Structural equality: a base predicate shared by every pass (condition-vs-rhs
 * matching, merging duplicate `if` conditions, later DCE/CSE). It must stay strict -
 * skipping a payload field or the type silently widens the relation, and the failure
 * mode is calling two non-equivalent trees equal.
 *
 * `diag::Span` is excluded: two subtrees copied from one generator template naturally
 * differ in line numbers. Logical equivalence (`x != 0` vs `0 != x`) is out of scope:
 * template copies are structurally identical anyway.
 *
 * Comparing types is required: `U1 (x) != U1 0` and `U32 (x) != U32 0` have the same
 * shape, but for x=2 the first truncates to 0 (false) and the second is true. */
inline bool is_same_node(const HNode &a, const HNode &b) {
  if (a.kind != b.kind || !types::same_type(a.ty, b.ty))
    return false;
  switch (a.kind) {
  case HKind::Const:
    if (a.const_bits != b.const_bits || a.const_id != b.const_id)
      return false;
    break;
  case HKind::StrLit:
    if (a.string_id != b.string_id)
      return false;
    break;
  case HKind::Local:
  case HKind::VarDecl:
    if (a.name != b.name)
      return false;
    break;
  case HKind::Global:
    if (a.global_id != b.global_id)
      return false;
    break;
  case HKind::Capture:
    if (a.capture_index != b.capture_index)
      return false;
    break;
  case HKind::Unary:
    if (a.un_op != b.un_op)
      return false;
    break;
  case HKind::Binary:
    if (a.bin_op != b.bin_op)
      return false;
    break;
  case HKind::Cast:
    if (a.cast_kind != b.cast_kind)
      return false;
    break;
  case HKind::Call:
    if (a.callee.kind != b.callee.kind || a.callee.index != b.callee.index)
      return false;
    break;
  case HKind::Member:
    if (a.field_index != b.field_index)
      return false;
    break;
  case HKind::While:
  case HKind::Break:
    if (a.label != b.label)
      return false;
    break;
  case HKind::Asm:
    return false; /* asm payload has no comparable semantics: never equal */
  default:
    break;
  }
  if (a.kids.size() != b.kids.size())
    return false;
  for (std::size_t i = 0; i < a.kids.size(); ++i) {
    if (!is_same_node(a.kids[i], b.kids[i]))
      return false;
  }
  return true;
}

/* Top level. `HirFunc.key` is the canonical instance key and `name` the output
 * symbol name. `main` is the program-root block: it takes no arguments and has no
 * instance key, so both may be empty; the uniqueness invariant covers `funcs[]`. */
/* Prefix-function marker. These five names are ordinary `def`s from the prefix, called
 * as `Call{FnId}` (not builtins), but codegen has hand-written IR for them (`body_*` in
 * lower.cc). A non-`None` marker means codegen skips `body` and emits that IR instead.
 *
 * sema decides: calling one of these names when no user def shadows it synthesizes an
 * instance with this marker and an empty `Block` body. */
enum class HPreBody {
  None,
  GetTime,
  Sleep,
  MemoryClear,
  MemoryCopy,
  ThreadExit
};

struct HParam {
  /* Bare name: the `$` of a source `$name` marks mutable storage rather than being
     * part of the name, and is stripped here. */
  std::string name;
  types::TypeRef ty;
  /* Source `$name` parameter: passed by reference. codegen turns it into a pointer
   * parameter, so body reads and writes alias the caller's storage (no copy-back). */
  bool by_ref = false;
};

struct HCapture {
  std::string name;
  types::TypeRef ty;
  int index = -1; /* slot index in the closure environment */
};

struct HirFunc {
  std::string key;
  /* Plain def name: no `$<sig>` and no `#L<line>`, which codegen derives for the output
   * symbol name. */
  std::string name;
  /* Canonical type-argument string of a generic instance; empty for non-generic. It
   * is the `$<sig>` part of the output name, also used in instance keys. Overload
   * disambiguation types are not part of it. */
  std::string inst_sig;
  /* Non-`None` = prefix function instance: codegen skips `body` and emits `body_*`.
   * Declared after `key`/`name` so dumps print fields in this order. */
  HPreBody pre_body = HPreBody::None;
  /* Capture instance number, the `$c<n>` part of the output name (assigned in first-seen
   * order); `-1` = no captures. codegen derives the symbol name but cannot count this
   * itself, since several capture instances of one def must stay distinguishable.
   * Nested defs are always `-1`. */
  int cap_index = -1;
  /* Declaration line of the def; the `#L<line>` part of the output name. */
  int decl_line = 0;
  /* Whether a top-level instance carries `#L<line>` in its output name: true when more
   * than one top-level def shares the name. This is a file-level fact codegen cannot
   * count from the HIR (it only sees instantiated defs), so sema decides it. Nested
   * defs are always false: their names always carry `#L<decl_line>`. */
  bool line_suffix = false;
  std::vector<HParam> params;
  std::vector<HCapture> caps;
  HNode body; /* always a Block */
  types::TypeRef ret;
};

/* `init_bits` is a global's compile-time constant initializer, folded by sema; the
 * same convention as `Const` applies (already truncated to `ty`, non-int types use 64
 * bits). Empty = no initializer. */
struct HirGlobal {
  std::string name;
  types::TypeRef ty;
  std::optional<uint64_t> init_bits;
};

/* An external symbol (source `kernel32.'Name'(...)`). There is no DLL dimension: the
 * library name is neither checked nor baked into the output, and the symbol name is the
 * host sidecar's `symbol` column.
 *
 * The shapes differ where the signatures do not match:
 *   - `Direct`: the source signature is the host prototype (`Sleep(DWORD)`); the call
 *     site has already converted the arguments per `params` and calls directly.
 *   - `OutParam64`: the host takes a pointer out-param and returns void while source
 *     writes zero args returning Int (`_get_system_time_precise_as_file_time`). codegen
 *     emits the equivalent inline at the call site (local slot + call + load). `ty` is
 *     still the value source sees. */
enum class HExternShape { Direct, OutParam64 };

struct HirExtern {
  std::string name;  /* host symbol name (sidecar `symbol` column) */
  types::TypeRef ty; /* return value as source sees it (`Void` = no value) */
  std::vector<types::TypeRef>
      params; /* source-side parameters (call sites convert to them); empty for OutParam64 */
  HExternShape shape = HExternShape::Direct;
};

struct HirString {
  std::string bytes;
  bool cstring = false; /* true for `c'...'`, the NUL-terminated form */
};

/* A struct's layout: `bits` is the whole aggregate's width and `offset` a field's
 * byte offset. `layout_struct()` in `sema/layout.cc` is the only implementation;
 * codegen looks offsets up here instead of recomputing them. */
struct HirField {
  std::string name;
  types::TypeRef ty;
  int offset = 0;
};

struct HirStruct {
  std::string name;
  int bits = 0;
  std::vector<HirField> fields; /* declaration order */
};

/* Folded named compile-time constants (`const #SIMULATION_STATE = ...`), i.e. the
 * constant pool:
 *   - integers: the pattern is in `bits` and referenced sites carry it in
 *     `Const.const_bits`; the pool entry exists for lookup by name and diagnostics;
 *   - non-integers (strings, arrays, aggregates): the value is `value` and references
 *     are `Const{const_id}`. Pooling matters because one declaration referenced N times
 *     must map to a single object for codegen to deduplicate.
 * An empty `value.ty` marks an integer constant. */
struct HirConst {
  std::string name;
  types::TypeRef ty;
  uint64_t bits = 0;
  HNode value;
};

struct Hir {
  HirFunc main;
  std::vector<HirFunc> funcs;
  std::vector<HirGlobal> globals;
  std::vector<HirExtern> externs;
  std::vector<HirString> strings;
  std::vector<HirConst> consts;
  std::vector<HirStruct> structs;
};

} // namespace sema
} // namespace simplexc
