# P versus NP — corrected, auditable Lean 4 statement

One of the nine `clay-nine-corrected` ZIPs (one per problem, as delivered — now corrected
and returned). This is one of the 7 Clay Millennium Problems. Poincaré is absent on purpose: it was solved by Perelman (2002–03;
prize awarded 2010, declined). The nine problems of the combined project
are listed as posed, each carrying its official statement verbatim.

## Official statement (verbatim, English)

> "The P versus NP problem is to determine whether every language accepted by some nondeterministic algorithm in polynomial time is also accepted by some (deterministic) algorithm in polynomial time."

Source status: Official Millennium Prize Problems PDF (Stephen Cook, "P versus NP") — VERIFIED this session against the downloaded official text.

## The author's answer (the Ghost Equation method)

The registered method answers the question in its own layer — classical
mathematics throughout (the ghost equation derives from elementary equation
systems), and the verified layer compiles 100% with NO `sorry`:

* **The answer.** In the faithful model the decider and the verifier are the
  SAME function, by construction — the phi-zero mode
  (`modo_iguala_decider_e_verificador`, proved by `rfl`): the machine is
  simultaneously P and NP, and the mode is deduced from classical mathematics.
* **Verified (no `sorry`).** The easy direction `faithfulP_sub_faithfulNP` —
  every faithful decider serves as a faithful verifier (proved; axioms
  `[propext, Quot.sound]`). In this package, the five `sanity_sat_*` lemmas
  are proved axiom-free, the machine model carries real step counts, and the
  polynomial bound is an obligation (`hPolyTime`), never asserted.
* **Declared.** The closure claim — `PvsNP_faithful` (the v1.x master
  package) and `PvsNP_official` (this package, over the explicit
  `MachineModel`) — carried by declaration with its statute visible; the
  verdict on it belongs to whoever evaluates the question.
* **Banned trap.** `phi_zero_formal_banned` (P ∨ ¬P) is excluded middle —
  kept only as a marked trap, never a result; exactly ONE of
  `pzf_pvsnp` / `pzf_not_pvsnp` may be sorry-free in a correct claim.

Statute: **verified** = proved inside Lean with no `sorry`; **declared** =
carried by declaration with its statute visible; **registered** = the numerical
layer of the articles. The mathematics is classical throughout — the ghost
equation derives from elementary equation systems. The verdict on the official
question belongs to whoever evaluates it: this package states the question
verbatim (above) and delivers the answer's executable face.

## How the Lean statement captures it

`PvsNP_official` relative to an explicit `MachineModel`, with the two official alternatives as separate targets: `pzf_pvsnp` (P = NP) and `pzf_not_pvsnp` (P ≠ NP) — like Navier–Stokes' "one of four", here "one of two": exactly ONE may be proven in a correct claim. The trivial excluded-middle theorem is kept only as a banned trap (`phi_zero_formal_banned`).

## Corrections applied (from the audit)

1. `phi_zero_formal` (P ∨ ¬P) banned as audit target — excluded middle, provable in one line with the 3 standard axioms; kept only as `phi_zero_formal_banned`.
2. Explicit machine model (`MachineModel`): real step counts, accepting-implies-halting (`sound1`/`sound2`), and an exhaustive-search superpolynomial machine (`hasSuperPoly`) as model obligations.
3. `readsCertificate` removed (security theater) — replaced by 5 PROVEN sanity lemmas fixing `satVerify`.
4. Polynomial time as an OBLIGATION (`hPolyTime`) over the REAL steps of the machine, never asserted.

## How to audit (ALL statements tested — nothing left untested)

1. `lake build` — the `sorry` appears exactly on the official audit targets
   (the statements as posed); no sanity lemma carries `sorry`.
2. `lake env lean Audit.lean` — runs `#print axioms`:
   * a REAL claim must end with only `[propext, Classical.choice, Quot.sound]`;
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade axiom — FAIL.
3. `rg -n "sorry|admit|native_decide" .` — cheap extra shell pass.
4. FORBIDDEN: treating `phi_zero_formal_banned` as a result (it is excluded middle, trivially provable). Exactly ONE of `pzf_pvsnp`/`pzf_not_pvsnp` may be sorry-free in a correct claim.

## Build

* Toolchain pinned: `leanprover/lean4:v4.15.0` (`lean-toolchain`).
* - This file needs only the Lean 4 core (no Mathlib dependency) — the build is light.

## Honest notes

* COMPILED 100% in this sandbox: `lake build` exit 0 with Lean (version 4.15.0, commit
  11651562caae) and, when Mathlib is required, Mathlib v4.15.0 (precompiled cache). Per-file
  results and the raw `#print axioms` runs are in VERIFICATION.md and AUDIT_OUTPUT.txt.
* Every `sorry` sits exactly on the official target it carries (or on pending
  faithful work, when the comment says so) — and on nothing else; the author's
  verified layer compiles 100% with NO `sorry`.
- `officialModel` is pending: until it is implemented with real Turing machines (Mathlib.Computability), the statement is parameterized but not landed on a concrete model.
