import Lake
open Lake DSL

/-
  lakefile.lean — configuration of the GhostPvsNP audit project.
  Declares the package name, the default library and the Mathlib dependency.
  Build: `lake build`   Audit: `#print axioms main_result` (in MainProof.lean)
-/

package «ghost_pvsnp» where
  -- no special lean options: keep the audit transparent

@[default_target]
lean_lib «GhostPvsNP» where
  -- the library modules: ProblemStatement, TheoryLemmas, MainProof,
  -- plus the companion re-exports Definitions and TheoryBase
  -- (all .lean files in the folder are compiled)

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.14.0"
