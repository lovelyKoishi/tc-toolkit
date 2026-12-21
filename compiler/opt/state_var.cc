/* state_var.cc - state-slot promotion; contract in state_var.hh. */
#include "state_var.hh"

#include "config.hh"     /* the single read point of the switch (`[opt] gsa`) */
#include "cycle_loop.hh" /* shared cycle-loop recognition */

#include "../sema/builtins.hh"

#include <cstddef>
#include <cstdint>
#include <iterator>
#include <map>
#include <string>
#include <utility>
#include <vector>

namespace simplexc {
namespace opt {
using namespace sema;
namespace {

constexpr int kLoad = static_cast<int>(HBuiltin::Load);
constexpr int kStore = static_cast<int>(HBuiltin::Store);
constexpr int kMin = static_cast<int>(HBuiltin::Min);

/* Upper bound on the state region size. The size comes from
 * `memory_clear(#SIMULATION_STATE, <size>)` in the source (external input); above
 * this bound the region counts as unavailable and we fall back to plain load/store. */
constexpr uint64_t kMaxStateBytes = 1u << 20; /* 1 MiB */

/* Name of the state region base in the source: `const #SIMULATION_STATE = Ptr <base>`. */
constexpr char kStateConst[] = "#SIMULATION_STATE";

/* Find `memory_clear(<state base>, <const size>)` and store the size in `size`.
 *
 * Not matched via `HPreBody::MemoryClear`: stdlib also defines `memory_clear`, and
 * call_named's pick_def precedes call_prefix, so real calls bind to the user function
 * instance (`pre_body == None`). Matching on the name plus arguments is what lines up
 * with the call written in the source. */
bool find_state_size(const HNode &n, const Hir &hir, uint64_t base,
                     uint64_t *size) {
  if (n.kind == HKind::Call && n.callee.kind == HCalleeKind::Func &&
      n.callee.index >= 0 &&
      static_cast<std::size_t>(n.callee.index) < hir.funcs.size() &&
      hir.funcs[static_cast<std::size_t>(n.callee.index)].name ==
          "memory_clear" &&
      n.kids.size() == 2) {
    /* Arguments are converted to the parameter types, so strip casts before matching. */
    const HNode *a0 = unwrap_casts(&n.kids[0]);
    const HNode *a1 = unwrap_casts(&n.kids[1]);
    if (a0 != nullptr && a1 != nullptr && a0->kind == HKind::Const &&
        a1->kind == HKind::Const && a0->const_bits == base) {
      *size = a1->const_bits;
      return true;
    }
  }
  for (const HNode &k : n.kids) {
    if (find_state_size(k, hir, base, size))
      return true;
  }
  return false;
}

/* Resolve the state region (base + size): the base comes from the `#SIMULATION_STATE`
 * entry in `Hir::consts` (expressions already fold `#SIMULATION_STATE + N` to bare
 * constants, leaving the name as the only anchor), the size from the argument of
 * `memory_clear(#SIMULATION_STATE, <size>)`. Returns false when either is missing or
 * the size exceeds the bound; the pass then does nothing. */
bool find_state_region(const Hir &hir, uint64_t *base, uint64_t *size) {
  uint64_t b = 0;
  bool have_base = false;
  for (const HirConst &c : hir.consts) {
    if (c.name == kStateConst) {
      b = c.bits;
      have_base = true;
      break;
    }
  }
  if (!have_base || b == 0)
    return false;

  uint64_t sz = 0;
  bool have_size = find_state_size(hir.main.body, hir, b, &sz);
  for (std::size_t i = 0; !have_size && i < hir.funcs.size(); ++i)
    have_size = find_state_size(hir.funcs[i].body, hir, b, &sz);
  if (!have_size || sz == 0 || sz > kMaxStateBytes)
    return false;

  *base = b;
  *size = sz;
  return true;
}

bool is_load(const HNode &n) {
  return n.kind == HKind::Call && n.callee.kind == HCalleeKind::Builtin &&
         n.callee.index == kLoad;
}

bool is_store(const HNode &n) {
  return n.kind == HKind::Call && n.callee.kind == HCalleeKind::Builtin &&
         n.callee.index == kStore;
}

/* Address expression resolved against the state region base. */
struct Addr {
  bool ours =
      false; /* state base present (or the folded address falls inside) */
  bool dynamic = false; /* non-constant term: this slot cannot be promoted */
  long offset = 0;      /* constant part, byte offset from the base */
  long span =
      0; /* bytes possibly touched when dynamic; 0 = unknown (give up) */
};

/* Bound of `min(<const>, ...)` used to size an indexed access: source like
 * `+ Int(min(7, ...) * 8)` covers 8 * (7 + 1) bytes. */
bool min_bound(const HNode &n, long *out) {
  if (n.kind == HKind::Call && n.callee.kind == HCalleeKind::Builtin &&
      n.callee.index == kMin && !n.kids.empty()) {
    /* The bound argument is nearly always wrapped in a cast (source writes
     * `min(7, (U64 ...))`); without stripping it the span stays unknown and the whole
     * promotion is dropped (seen as `stv slots=0`). */
    const HNode *k = unwrap_casts(&n.kids[0]);
    if (k != nullptr && k->kind == HKind::Const) {
      *out = static_cast<long>(k->const_bits);
      return true;
    }
  }
  for (const HNode &k : n.kids) {
    if (min_bound(k, out))
      return true;
  }
  return false;
}

void walk_addr(const HNode &n, uint64_t base, Addr *a) {
  if (n.kind == HKind::Const) {
    if (n.const_bits == base) {
      a->ours = true; /* the base itself adds no offset */
      return;
    }
    a->offset += static_cast<long>(n.const_bits);
    return;
  }
  if (n.kind == HKind::Binary && n.kids.size() == 2 &&
      n.bin_op == HBinOp::Add) {
    walk_addr(n.kids[0], base, a);
    walk_addr(n.kids[1], base, a);
    return;
  }
  /* Non-constant term: indexed access. */
  a->dynamic = true;
  long k = 0;
  if (a->span == 0 && min_bound(n, &k))
    a->span = 8 * (k + 1);
}

Addr match_addr(const HNode &n, uint64_t base, uint64_t size) {
  Addr a;
  if (n.kind == HKind::Const) {
    /* sema may fold `#SIMULATION_STATE + k` into a single constant. */
    if (n.const_bits >= base && n.const_bits < base + size) {
      a.ours = true;
      a.offset = static_cast<long>(n.const_bits - base);
    }
    return a;
  }
  walk_addr(n, base, &a);
  return a;
}

/* One accessed slot. */
struct Slot {
  bool init = false;
  types::TypeRef ty;
  HNode load_node; /* template for the init: copy of one `load(<ty>, addr)` */
  HNode
      store_node; /* template for the write-back: copy of one `store(addr, _)` */
  bool written = false;
  bool conflict = false; /* two types at one offset: do not guess the width */
};

/* Type equality by structure, not by pointer: types::TypeRef is not interned
 * everywhere, so the `U32` from `load(<U32>)` and from the Cast in
 * `store(..., U32 (...))` can be two objects. Comparing pointers would report a
 * conflict and skip the slot (observed as `stv slots=0`). */
bool same_ty(const types::TypeRef &a, const types::TypeRef &b) {
  if (a == b)
    return true;
  if (!a || !b)
    return true; /* missing type info (e.g. None in `store`): let it pass */
  if (a->kind != b->kind || a->bits != b->bits ||
      a->is_signed != b->is_signed || a->is_bool != b->is_bool ||
      a->name != b->name) {
    return false;
  }
  if (a->kind == types::TypeKind::Array || a->kind == types::TypeKind::Str)
    return same_ty(a->elem, b->elem);
  if (a->kind == types::TypeKind::Struct) {
    if (a->fields.size() != b->fields.size())
      return false;
    for (std::size_t i = 0; i < a->fields.size(); ++i) {
      if (a->fields[i].first != b->fields[i].first ||
          !same_ty(a->fields[i].second, b->fields[i].second)) {
        return false;
      }
    }
  }
  return true;
}

void note(std::map<long, Slot> *slots, long off, const HNode &n, bool store) {
  Slot &s = (*slots)[off];
  if (store) {
    if (n.kids.size() != 2)
      return;
    if (s.store_node.kids.empty())
      s.store_node = n;
    if (!s.init) {
      s.init = true;
      s.ty = n.kids[1].ty;
    } else if (!same_ty(s.ty, n.kids[1].ty)) {
      s.conflict = true;
    }
    s.written = true;
    return;
  }
  if (n.kids.size() != 1)
    return;
  if (s.load_node.kids.empty())
    s.load_node = n;
  if (!s.init) {
    s.init = true;
    s.ty = n.ty;
  } else if (!same_ty(s.ty, n.ty)) {
    s.conflict = true;
  }
}

void scan(HNode &n, uint64_t base, uint64_t size, std::map<long, Slot> *slots,
          std::vector<std::pair<long, long>> *dyn) {
  if (is_load(n) && n.kids.size() == 1) {
    const Addr a = match_addr(n.kids[0], base, size);
    if (a.ours) {
      if (a.dynamic)
        dyn->push_back({a.offset, a.span});
      else
        note(slots, a.offset, n, false);
    }
  } else if (is_store(n) && n.kids.size() == 2) {
    const Addr a = match_addr(n.kids[0], base, size);
    if (a.ours) {
      if (a.dynamic)
        dyn->push_back({a.offset, a.span});
      else
        note(slots, a.offset, n, true);
    }
  }
  for (HNode &k : n.kids)
    scan(k, base, size, slots, dyn);
}

/* Replace accesses with variable names; recurse first since a store rhs may hold a load. */
void rewrite(HNode &n, uint64_t base, uint64_t size,
             const std::map<long, std::string> &names) {
  for (HNode &k : n.kids)
    rewrite(k, base, size, names);

  if (n.kind == HKind::ExprStmt && n.kids.size() == 1 && is_store(n.kids[0])) {
    const HNode &st = n.kids[0];
    if (st.kids.size() != 2)
      return;
    const Addr a = match_addr(st.kids[0], base, size);
    if (!a.ours || a.dynamic)
      return;
    const auto it = names.find(a.offset);
    if (it == names.end())
      return;
    HNode as = n; /* ExprStmt -> Assign, keeping the span */
    as.kind = HKind::Assign;
    as.kids.clear();
    HNode lhs = st.kids[0]; /* borrow the address node's span */
    lhs.kind = HKind::Local;
    lhs.kids.clear();
    lhs.name = it->second;
    lhs.ty = st.kids[1].ty;
    as.kids.push_back(std::move(lhs));
    as.kids.push_back(st.kids[1]);
    n = std::move(as);
    return;
  }

  if (is_load(n) && n.kids.size() == 1) {
    const Addr a = match_addr(n.kids[0], base, size);
    if (!a.ours || a.dynamic)
      return;
    const auto it = names.find(a.offset);
    if (it == names.end())
      return;
    HNode v = n; /* keep span and ty */
    v.kind = HKind::Local;
    v.kids.clear();
    v.name = it->second;
    n = std::move(v);
  }
}

HNode *parent_of(HNode &n, HNode *target) {
  for (HNode &k : n.kids) {
    if (&k == target)
      return &n;
    if (HNode *p = parent_of(k, target))
      return p;
  }
  return nullptr;
}

std::string slot_var(long off) { return "__stv_" + std::to_string(off); }

} // namespace

long promote_state_slots(Hir &hir, const StateVarOptions &opt) {
  if (opt.funcs.empty())
    return 0;
  uint64_t base = 0, size = 0;
  if (!find_state_region(hir, &base, &size))
    return 0;

  long promoted = 0;
  long writes = 0;
  for (HirFunc &f : hir.funcs) {
    bool wanted = false;
    for (const std::string &name : opt.funcs) {
      if (f.name == name) {
        wanted = true;
        break;
      }
    }
    if (!wanted)
      continue;
    HNode *loop = find_cycle_loop(f.body, hir);
    if (loop == nullptr || loop->kids.size() < 2)
      continue; /* no loop recognized: do nothing (fail open) */
    HNode *body = &loop->kids[1];

    /* 1) Scan: static slots and indexed-access ranges. */
    std::map<long, Slot> slots;
    std::vector<std::pair<long, long>> dyn;
    scan(*body, base, size, &slots, &dyn);

    /* 2) An indexed access may hit any slot: exclude its range from the promotion
     *    set; an unknown range aborts the whole promotion. */
    auto blocked = [&dyn](long off) {
      for (const auto &r : dyn) {
        if (r.second <= 0)
          return true; /* unknown range: give up entirely */
        if (off >= r.first && off < r.first + r.second)
          return true;
      }
      return false;
    };

    std::map<long, std::string> names;
    for (const auto &kv : slots) {
      const long off = kv.first;
      const Slot &s = kv.second;
      if (!s.init || s.conflict || blocked(off))
        continue;
      names[off] = slot_var(off);
    }
    if (names.empty())
      continue;

    /* 3) Rewrite the loop body. */
    rewrite(*body, base, size, names);

    /* 4) Insert inits before the loop and write-backs after it. */
    HNode *parent = parent_of(f.body, loop);
    if (parent == nullptr)
      continue;
    std::size_t at = 0;
    for (std::size_t k = 0; k < parent->kids.size(); ++k) {
      if (&parent->kids[k] == loop) {
        at = k;
        break;
      }
    }
    std::vector<HNode> inits;
    std::vector<HNode> backs;
    for (const auto &kv : names) {
      const long off = kv.first;
      Slot &s = slots[off];
      HNode load;
      if (!s.load_node.kids.empty()) {
        load =
            s.load_node; /* reuse the first load seen: ty and address are ready */
      } else {
        /* Written but never read: synthesize `load(<slot ty>, addr)` from the store addr. */
        load.kind = HKind::Call;
        load.ty = s.ty;
        load.span.line = loop->span.line;
        load.callee.kind = HCalleeKind::Builtin;
        load.callee.index = kLoad;
        load.kids.push_back(s.store_node.kids[0]);
      }
      HNode init;
      init.kind = HKind::VarDecl;
      init.name = kv.second;
      init.ty = s.ty;
      init.span.line = loop->span.line;
      init.kids.push_back(std::move(load));
      inits.push_back(std::move(init));

      if (s.written && !s.store_node.kids.empty()) {
        HNode st = s.store_node; /* copy of store(addr, _) */
        HNode v;
        v.kind = HKind::Local;
        v.ty = s.ty;
        v.name = kv.second;
        v.span.line = loop->span.line;
        st.kids[1] = std::move(v);
        HNode ex;
        ex.kind = HKind::ExprStmt;
        ex.span.line = loop->span.line;
        ex.kids.push_back(std::move(st));
        backs.push_back(std::move(ex));
        ++writes;
      }
      ++promoted;
    }

    parent->kids.insert(parent->kids.begin() + static_cast<std::ptrdiff_t>(at),
                        std::make_move_iterator(inits.begin()),
                        std::make_move_iterator(inits.end()));
    at += inits.size();
    parent->kids.insert(parent->kids.begin() +
                            static_cast<std::ptrdiff_t>(at + 1),
                        std::make_move_iterator(backs.begin()),
                        std::make_move_iterator(backs.end()));

    if (opt.report != nullptr)
      *opt.report +=
          f.name + " stv_slots=" + std::to_string(names.size()) + ";";
  }
  if (opt.writes != nullptr)
    *opt.writes = writes;
  return promoted;
}

bool StateVarPass::run(Hir &hir, diag::PassStats *stats) {
  /* The single read point of the switch: `[opt] gsa` (env TC_OPT_GSA is absorbed by
   * config); there is no separate `[opt] stv` key. */
  if (!tc::config::Config::instance().get_bool("opt", "gsa"))
    return false;
  long writes = 0;
  StateVarOptions opt;
  opt.writes = &writes;
  const long slots = promote_state_slots(hir, opt);
  if (stats != nullptr) {
    /* Always report: `slots=0` is information too (switch on, nothing promotable). */
    stats->kv.emplace_back("slots", std::to_string(slots));
    stats->kv.emplace_back("writes", std::to_string(writes));
    if (slots <= 0) {
      /* On 0, also report the premises: was the region found (0/0 = not found). */
      uint64_t base = 0, size = 0;
      find_state_region(hir, &base, &size);
      stats->kv.emplace_back("base", std::to_string(base));
      stats->kv.emplace_back("size", std::to_string(size));
    }
  }
  return slots > 0;
}

} // namespace opt
} // namespace simplexc
