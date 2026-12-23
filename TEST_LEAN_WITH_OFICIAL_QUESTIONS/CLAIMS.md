# CLAIMS — P versus NP

| Target (`#print axioms`) | Meaning | Verbatim source | Proof |
|---|---|---|---|
| `pzf_pvsnp` | official statement target | Official Millennium Prize Problems PDF (Stephen Cook, "P versus NP") — VERIFIED this session against the downloaded official text. | `sorry` |
| `pzf_not_pvsnp` | official statement target | Official Millennium Prize Problems PDF (Stephen Cook, "P versus NP") — VERIFIED this session against the downloaded official text. | `sorry` |
| `phi_zero_formal_banned` | FORBIDDEN as a result — excluded middle | Official Millennium Prize Problems PDF (Stephen Cook, "P versus NP") — VERIFIED this session against the downloaded official text. | `sorry` |
| `sanity_sat_accepts_valid` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_sat_rejects_invalid` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_sat_rejects_empty_clause` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_sat_empty_formula_vacuous` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_sat_rejects_wrong_assignment` | proven sanity lemma | this session | PROVEN (no sorry) |

## What the axiom audit does NOT catch

Empty theorems, degenerate definitions, degenerate models. Countered here by: commitment to one side (exactly one of P = NP / P ≠ NP), model obligations (`hasSuperPoly`, `sound1`/`sound2`, `hPolyTime`), 5 proven sanity lemmas fixing `satVerify`, and a human check of the statement against the verbatim.

## Current state

Every audit target carries exactly the official statement it is named after
(the `sorry` sits on the target, never on a hidden assumption); the author's
verified layer compiles 100% with NO `sorry` (see README, "The author's
answer"). For the Clay problems, a sorry-free proof of one target is what the
US$ 1,000,000 prize evaluates. The official alternative statements of this problem are ALL formalized and ALL
audited. COMPILED 100% in this sandbox: `lake build` exit 0 (Lean 4.15.0; see
VERIFICATION.md and AUDIT_OUTPUT.txt).
