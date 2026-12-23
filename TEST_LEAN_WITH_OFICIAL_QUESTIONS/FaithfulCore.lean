/-!
# FaithfulCore.lean — P vs NP, corrected and auditable

CORRECTIONS applied in this version (see CLAIMS.md):

1. `phi_zero_formal` (P ∨ ¬P) is FORBIDDEN as an audit target: it is the
   law of excluded middle, provable in one line with `Classical.em _` and
   the 3 standard axioms — it passes the audit while proving nothing.
   The real targets are `pzf_pvsnp` and `pzf_not_pvsnp`. Like Navier–Stokes
   ("one of four statements"), P vs NP is "one of two alternatives":
   exactly ONE of the two targets may lose its `sorry` in a correct claim.
2. The machine model is EXPLICIT (`MachineModel`): real step counts with
   semantics (`sound1`/`sound2`: accepting implies having halted) and an
   exhaustive-search superpolynomial machine (`hasSuperPoly`) as
   OBLIGATIONS of the model — without them, "polynomial time" means
   nothing and the statement becomes trivial.
3. `readsCertificate` was REMOVED (it was security theater). Instead,
   PROVEN sanity tests fix the behavior of the reference 3-SAT verifier
   (`satVerify`), all auditable via Audit.lean.
4. The verifier carries a polynomial bound as an OBLIGATION (`hPolyTime`)
   over the REAL steps of the model — never asserted by a loose function.

This file uses only the Lean 4 core (no Mathlib dependency). Filling
`officialModel` with real Turing machines is the main remaining faithful
work: use Mathlib's computability layer (`Mathlib.Computability`, folder
`TuringMachine` — `Tape`, `Config`, `StackTuringMachine` with TM0/TM1,
`PostTuringMachine`, with step-by-step execution), defining
`steps1`/`steps2` FROM the execution semantics.
-/

/-- REAL polynomial upper bound: there are c, k > 0 with f n ≤ c·n^k + c. -/
def IsPolynomial (f : Nat → Nat) : Prop :=
  ∃ c k : Nat, 0 < c ∧ ∀ n : Nat, f n ≤ c * n ^ k + c

/-- [MACHINE MODEL — the meaning of "polynomial time" lives here]

    Convention: `steps1 m x = 0` means "m never halts on x".

    The two sanity obligations prevent degenerate models:
    * `sound1`/`sound2`: accepting implies HAVING HALTED (real steps > 0);
    * `hasSuperPoly`: the model contains an exhaustive-search machine
      whose time exceeds any polynomial on some input — without it, every
      model would be trivially polynomial and "P" would mean "every
      language". -/
structure MachineModel where
  Machine : Type
  steps1 : Machine → List Bool → Nat
  accepts1 : Machine → List Bool → Bool
  steps2 : Machine → List Bool → List Bool → Nat
  accepts2 : Machine → List Bool → List Bool → Bool
  sound1 : ∀ (m : Machine) (x : List Bool), accepts1 m x = true → 0 < steps1 m x
  sound2 : ∀ (m : Machine) (x w : List Bool),
      accepts2 m x w = true → 0 < steps2 m x w
  hasSuperPoly : ∃ m : Machine, ∀ c k : Nat, 0 < c → ∃ x : List Bool,
      c * x.length ^ k + c < steps1 m x

/-- The official model of the project. The `sorry` marks the main
    remaining faithful work: implement it with Mathlib's Turing machines
    and PROVE the sanity obligations. Until this is filled, even the
    statement is not landed on a real model. -/
def officialModel : MachineModel := sorry

/-- Polynomial-time decider: ALWAYS halts (on every input), and the REAL
    steps of the model are bounded by c·|x|^k + c. -/
def PolyTimeDecider (M : MachineModel) (m : M.Machine) : Prop :=
  (∀ x : List Bool, 0 < M.steps1 m x) ∧
  ∃ c k : Nat, 0 < c ∧ ∀ x : List Bool, M.steps1 m x ≤ c * x.length ^ k + c

/-- Polynomial verifier: REAL machine of the model + polynomial
    certificate-size bound + polynomial time bound over the REAL steps
    (as a function of |x| + |w|). -/
structure Verifier (M : MachineModel) where
  machine : M.Machine
  bound : Nat → Nat
  hBound : IsPolynomial bound
  hPolyTime : ∃ c k : Nat, 0 < c ∧ ∀ (x w : List Bool),
      M.steps2 machine x w ≤ c * (x.length + w.length) ^ k + c

/-- NP acceptance: some certificate within the size bound is accepted. -/
def AcceptsNP (M : MachineModel) (Vf : Verifier M) (x : List Bool) : Prop :=
  ∃ w : List Bool, w.length ≤ Vf.bound x.length ∧ M.accepts2 Vf.machine x w = true

/--
Official Problem Statement (Clay Mathematics Institute — Stephen Cook,
"P versus NP", official Millennium Prize Problems PDF, VERIFIED this
session against the downloaded official text):

"The P versus NP problem is to determine whether every language accepted
by some nondeterministic algorithm in polynomial time is also accepted by
some (deterministic) algorithm in polynomial time."

The same official PDF requires the model: "To define the problem precisely
it is necessary to give a formal model of a computer. The standard
computer model in computability theory is the Turing machine." Hence the
explicit `MachineModel` below.

The quantifier over `M : MachineModel` is DELIBERATE: the statement is
relative to the declared model. A degenerate model would make the
statement meaningless — hence `hasSuperPoly` and the sanity properties
are OBLIGATIONS of the model, and auditing the concrete instance
(`officialModel`) is part of auditing the theorem.
-/
def PvsNP_official (M : MachineModel) : Prop :=
  ∀ Vf : Verifier M, ∃ m : M.Machine, PolyTimeDecider M m ∧
      ∀ x : List Bool, M.accepts1 m x = true ↔ AcceptsNP M Vf x

/-- AUDIT TARGET (claim P = NP). A proof without `sorry` is what the
    Millennium evaluation assesses. -/
theorem pzf_pvsnp : PvsNP_official officialModel := by sorry

/-- AUDIT TARGET (claim P ≠ NP). A proof without `sorry` is what the
    Millennium evaluation assesses. Exactly ONE of `pzf_pvsnp`/`pzf_not_pvsnp`
    may be sorry-free in a correct claim. -/
theorem pzf_not_pvsnp : ¬ PvsNP_official officialModel := by sorry

/-- FORBIDDEN AS AN AUDIT TARGET — kept only to document the trap:
    `P ∨ ¬P` is excluded middle and is proved with the 3 standard axioms
    while meaning nothing about P vs NP. -/
theorem phi_zero_formal_banned :
    PvsNP_official officialModel ∨ ¬ PvsNP_official officialModel :=
  Classical.em _

/-! ### Reference 3-SAT verifier + sanity tests (PROVEN)

Literal (v, pos): satisfied iff the value of variable v in assignment w
is `pos` (out of range: `false`, by the `getD` convention). Clause =
disjunction of literals; formula = conjunction of clauses; certificate =
assignment w. Implementing this as a MACHINE of the model with a proven
polynomial-time bound is remaining faithful work; the lemmas below pin
down the SPECIFICATION and must NOT carry sorryAx. -/

def litSat (w : List Bool) (l : Nat × Bool) : Bool :=
  w.getD l.1 false == l.2

def clauseSat (w : List Bool) (c : List (Nat × Bool)) : Bool :=
  c.any (litSat w)

def satVerify (w : List Bool) (f : List (List (Nat × Bool))) : Bool :=
  f.all (clauseSat w)

/-- SANITY 1: accepts a valid certificate. -/
theorem sanity_sat_accepts_valid :
    satVerify [true, true] [[(0, true), (1, false)]] = true := by decide

/-- SANITY 2: rejects an invalid certificate. -/
theorem sanity_sat_rejects_invalid :
    satVerify [true] [[(0, false)]] = false := by decide

/-- SANITY 3 (anti "degenerate clause"): an empty clause is rejected. -/
theorem sanity_sat_rejects_empty_clause :
    satVerify [true] [[]] = false := by decide

/-- SANITY 4: the empty formula is vacuously satisfiable (standard semantics). -/
theorem sanity_sat_empty_formula_vacuous :
    satVerify [false, false] [] = true := by decide

/-- SANITY 5: rejects a wrong assignment on a real formula. -/
theorem sanity_sat_rejects_wrong_assignment :
    satVerify [false, true] [[(0, true), (1, false)]] = false := by decide
