import Lake
open Lake DSL

package «pvsnp» where
  -- PROJECT RULE: no `native_decide` — it introduces `Lean.ofReduceBool`
  -- and fails the axiom audit (see Audit.lean).

@[default_target]
lean_lib «FaithfulCore» where
  -- root module: FaithfulCore.lean
