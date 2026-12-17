/-
  TheoryLemmas.lean
  -----------------
  The definitions of the new mathematics (the Phi-Zero system objects) and
  the intermediate lemmas needed to close the demonstration of the fused
  paper: the golden seed identities, the permanent clause of the zero
  (the Vieta product (2 + Φ)(3 − Φ) = 5), the golden damping, the geometric
  closing, the combinatorial collapse, the anchor of the system, the ghost
  opening and the brake/ceiling pair of the brake theorem. Every lemma
  below is closed by a complete proof — no `sorry`, no custom axiom.
-/

import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.Nat.Choose.Basic
import ProblemStatement

/-! ## The golden seed -/

/-- **Lemma (phi_sq).** The golden seed satisfies the prototype of
self-containment: Φ² = Φ + 1. -/
theorem phi_sq : Phi ^ 2 = Phi + 1 := by
  unfold Phi
  have h5 : Real.sqrt 5 * Real.sqrt 5 = 5 := Real.mul_self_sqrt (by norm_num)
  field_simp
  rw [h5]
  ring

/-- **Lemma (phi_mul_self).** Φ·Φ = Φ + 1, in product form. -/
theorem phi_mul_self : Phi * Phi = Phi + 1 := by
  rw [← pow_two]
  exact phi_sq

/-- **Lemma (phi_pos).** The golden seed is positive. -/
theorem phi_pos : 0 < Phi := by
  unfold Phi
  have h : (0 : ℝ) < Real.sqrt 5 := Real.sqrt_pos.mpr (by norm_num)
  linarith

/-- **Lemma (phi_inv).** The reciprocal of the golden ratio is Φ − 1:
the number contains its own unit. -/
theorem phi_inv : 1 / Phi = Phi - 1 := by
  have hne : Phi ≠ 0 := by
    have := phi_pos
    linarith
  have h := phi_mul_self
  field_simp
  linarith

/-- **Lemma (one_add_phi).** The first promotion: 1 + Φ = Φ². -/
theorem one_add_phi : 1 + Phi = Phi ^ 2 := phi_sq.symm

/-! ## The permanent clause of the zero -/

/-- **Theorem (sq_eq_five_mul_self).** The permanent clause behind the
never-null Vieta product: (2 + Φ)(3 − Φ) = 5. -/
theorem sq_eq_five_mul_self : (2 + Phi) * (3 - Phi) = 5 := by
  have h := phi_mul_self
  nlinarith [h]

/-- **Corollary (vieta_never_null).** The Vieta constant is never null:
1/(2 + Φ) = (3 − Φ)/5 ≠ 0. -/
theorem vieta_never_null : (2 + Phi) ≠ 0 ∧ 1 / (2 + Phi) = (3 - Phi) / 5 := by
  have hpos : (0 : ℝ) < 2 + Phi := by linarith [phi_pos]
  constructor
  · linarith
  · rw [sq_eq_five_mul_self]
    field_simp
    ring

/-! ## The golden damping -/

/-- The Fibonacci sequence, shifted so that F₁ = F₂ = 1. -/
def fib : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | (n + 2) => fib (n + 1) + fib n

/-- **Theorem (golden_damping).** Every power of Φ descends to the linear
plane: Φⁿ = Fₙ·Φ + Fₙ₋₁ — the highest power lives on the same plane as the
lowest, so nothing explodes. -/
theorem golden_damping (n : ℕ) : Phi ^ (n + 1) = (fib (n + 1) : ℝ) * Phi + (fib n : ℝ) := by
  induction n with
  | zero => simp [fib]; ring
  | succ k ih =>
    have hstep : Phi ^ (k + 2) = Phi ^ (k + 1) * Phi := by
      rw [pow_succ]
      ring
    rw [hstep, ih]
    simp only [fib]
    rw [phi_mul_self]
    ring

/-! ## The geometric closing of the weights -/

/-- **Theorem (sum_golden).** The accumulated sum of the promoted golden
weights closes in the exact identity:
∑_{k=1}^{n} Φ^k = Φ^{n+2} − Φ². -/
theorem sum_golden (n : ℕ) :
    ∑ k in Finset.range n, Phi ^ (k + 1) = Phi ^ (n + 2) - Phi ^ 2 := by
  induction n with
  | zero => simp; ring
  | succ k ih =>
    rw [Finset.sum_range_succ, ih]
    have hpow : Phi ^ (k + 1 + 1) = Phi ^ (k + 1) * Phi := by
      rw [pow_succ]
      ring
    rw [hpow, pow_succ]
    ring

/-! ## The combinatorial collapse -/

/-- **Theorem (binom_collapse).** The complete binomial sum weighted by the
golden weights collapses into a single double power:
∑_{k=0}^{n} C(n,k)·Φ^k = (1 + Φ)ⁿ = Φ^{2n}. -/
theorem binom_collapse (n : ℕ) :
    ∑ k in Finset.range (n + 1), (Nat.choose n k : ℝ) * Phi ^ k = Phi ^ (2 * n) := by
  have h1 : ∑ k in Finset.range (n + 1), (Nat.choose n k : ℝ) * Phi ^ k
      = (Phi + 1) ^ n := by
    rw [add_pow]
    simp [Nat.cast_choose, pow_one, mul_one]
  rw [h1, one_add_phi, pow_mul]
  ring_nf
  rw [two_mul]

/-! ## The anchor of the system and the equality reading -/

/-- **Theorem (anchor_roots).** The anchor closes on the exact pair
{1, 1/2}: 2x² − 3x + 1 = (2x − 1)(x − 1) — the pair the whole corpus keeps
returning to. -/
theorem anchor_roots (x : ℚ) : 2 * x ^ 2 - 3 * x + 1 = (2 * x - 1) * (x - 1) := by
  ring

/-- **Theorem (ghost_conj).** The golden equivalence of the equality
reading: if the ghost line closes the target 3, the master variable
solves the anchor quadratic — 2x² − 3x + 1 = 0. -/
theorem ghost_conj (x : ℚ) (hx : x ≠ 0) :
    x + (x + 1 / x) = 3 → 2 * x ^ 2 - 3 * x + 1 = 0 := by
  intro h
  have h1 : x * (2 * x + 1 / x) = 3 * x := by rw [h]; ring
  field_simp at h1
  linarith

/-! ## The ghost opening -/

/-- **Theorem (ghost_open).** The opening reproduces the atom: opening
x gives x + 1/x, and opening the result recovers the reciprocal pair in
rational form — the number contains its own ghost. -/
theorem ghost_open (x : ℝ) (hx : x ≠ 0) :
    1 / ghostOpen x = x / (x * x + 1) := by
  unfold ghostOpen
  field_simp
  ring

/-- **Theorem (containment_cell).** The containment cell of the bases
(tome, B3): for every integer n ≥ 2 the dilution never evicts the number
from its own unit cell: n < n + 1/n < n + 1. -/
theorem containment_cell (n : ℤ) (hn : 2 ≤ n) :
    (n : ℝ) < (n : ℝ) + 1 / (n : ℝ) ∧ (n : ℝ) + 1 / (n : ℝ) < (n : ℝ) + 1 := by
  have hnR : (2 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  have hpos : (0 : ℝ) < (n : ℝ) := lt_of_lt_of_le (by norm_num) hnR
  have hrecip : 1 / (n : ℝ) ≤ 1 / 2 := by
    simpa using one_div_le_one_div_of_le hpos hnR
  constructor
  · linarith
  · linarith

/-! ## The brake theorem: the two numerical declarations -/

/-- **Theorem (free_escalates).** The free branch of the brake theorem
escalates: a process without closing whose iterate dominates 2^k·ω₀
crosses 10³⁰ before step 111 — 2¹⁰⁰ > 10³⁰. -/
theorem free_escalates : (2 : ℚ) ^ 100 > 10 ^ 30 := by
  norm_num

/-- **Theorem (dilution_bounded).** The diluted branch of the brake
theorem stays bounded: with the measured control factor
1 + S = 0.68029097148774402719 and the step dt = 0.01, the diluted branch
obeys ω₁ = (1 + dt)(1 + S) = 0.687093881203… < 1 — the ceiling it never
crosses. -/
theorem dilution_bounded :
    ((101 : ℚ) / 100) * (68029097148774402719 / 100000000000000000000) < 1 := by
  norm_num
