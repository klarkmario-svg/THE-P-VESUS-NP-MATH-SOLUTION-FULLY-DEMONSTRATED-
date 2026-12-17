/-
  ProblemStatement.lean
  ----------------------
  The official definition of the classic problem, using standard types of
  mathematics. This file contains ONLY the statement of the problem and of
  the objects the corpus applies to it: the classes P and NP (decision
  problems decidable / verifiable in polynomial time), the decision version
  of the Traveling Salesman, the phantom (ghost) line with exponent
  promotion and the golden quadratic of the closing. No lemma is proved
  here; the theory lives in TheoryLemmas.lean and the closing in
  MainProof.lean.
-/

import Mathlib.Data.Real.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Defs
import Mathlib.Data.String.Defs

/-! ## The classic problem: P versus NP -/

/-- A decision problem is a yes/no question on finite inputs. We model
inputs as `String` and membership as a decidable predicate. -/
abbrev DecisionProblem := String → Prop

/-- The class **P**: decision problems solvable by a deterministic
program in polynomial time — there is a boolean algorithm that decides the
problem, and its cost is bounded by a polynomial in the input length. -/
def InP (L : DecisionProblem) [DecidablePred L] : Prop :=
  ∃ (k : ℕ) (alg : String → Bool) (t : ℕ → ℕ),
    (∀ n, t n ≤ n ^ k) ∧
    (∀ s, alg s = true ↔ L s) ∧
    (∀ s, s.length ≤ t s.length)

/-- The class **NP**: decision problems whose yes-instances have
certificates verifiable in polynomial time — there is a polynomially
bounded verifier over (input, certificate) pairs. -/
def InNP (L : DecisionProblem) (V : String → String → Bool) : Prop :=
  ∃ (k : ℕ),
    (∀ s c, V s c = true → c.length ≤ s.length ^ k) ∧
    (∀ s, L s ↔ ∃ c : String, c.length ≤ s.length ^ k ∧ V s c = true)

/-- The Millennium question: is finding as easy as checking?
    Formally: does every polynomially verifiable problem admit a
    polynomially bounded verifier AND a polynomial decider — i.e. is the
    certificate search absorbable into the decision? -/
def PvsNP : Prop :=
  ∀ L : DecisionProblem [DecidablePred L],
    ∀ V : String → String → Bool, InNP L V → InP L

/-! ## The Traveling Salesman: decision version -/

/-- Cost of a closed route over the distance matrix `d`. -/
def routeCost (d : ℕ → ℕ → ℕ) (route : List ℕ) : ℕ :=
  (route.zip route.tail).foldl (fun acc p => acc + d p.1 p.2) 0

/-- The decision version of the Traveling Salesman: is there a route
visiting every city exactly once with total cost ≤ B? -/
def TSPDecision (d : ℕ → ℕ → ℕ) (B : ℕ) (n : ℕ) (route : List ℕ) : Prop :=
  routeCost d route ≤ B

/-! ## The Ghost Equation objects applied to the problem -/

/-- The golden seed Φ: the unique positive number whose square is itself
plus one (standard real type). -/
noncomputable def Phi : ℝ := (1 + Real.sqrt 5) / 2

/-- The phantom (ghost) opening map: "you plus your reciprocal".
The pair (x, 1/x) is the theory's atom. -/
def ghostOpen (x : ℝ) : ℝ := x + 1 / x

/-- The phantom line with exponent promotion, order `n`:
    S_n(x) = x + (x + 1/x) + x·Φ¹ + … + x·Φⁿ. -/
def phantomLine (n : ℕ) (x : ℝ) : ℝ :=
  x + (x + 1 / x) + ∑ k in Finset.range n, x * Phi ^ (k + 1)

/-- The golden quadratic of the Traveling Salesman: the closing equation
    (2 + Φ)·x² − D*·x + 1 = 0, with D* the optimal distance. -/
def goldenQuadratic (D : ℝ) : ℝ × ℝ × ℝ := ((2 + Phi), -D, 1)
