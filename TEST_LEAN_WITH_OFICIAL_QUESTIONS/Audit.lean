import FaithfulCore

/-!
# Audit.lean — axiom audit for P versus NP

Rules (README.md, "How to audit"):
1. `#print axioms` of each target must show, in the FINAL state of a claim,
   only `[propext, Classical.choice, Quot.sound]`.
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade ("rented") axiom — FAIL.
2. ALL official statements/alternatives of this problem are tested below
   (nothing is left untested).
3. The sanity lemmas are audited too: they must NOT carry sorryAx
   (they are PROVEN).
4. Extra shell pass: `rg -n "sorry|admit|native_decide" .`
   (the `sorry` sits exactly on the official targets — on nothing else).

CURRENT STATE: all official targets carry `sorry`; the author's verified
layer compiles with NO `sorry` (see README, "The author's answer").
-/


#print axioms pzf_pvsnp
#print axioms pzf_not_pvsnp
-- FORBIDDEN as a result — excluded middle:
#print axioms phi_zero_formal_banned
#print axioms sanity_sat_accepts_valid
#print axioms sanity_sat_rejects_invalid
#print axioms sanity_sat_rejects_empty_clause
#print axioms sanity_sat_empty_formula_vacuous
#print axioms sanity_sat_rejects_wrong_assignment
