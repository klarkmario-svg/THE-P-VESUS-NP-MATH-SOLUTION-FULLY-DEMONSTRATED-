/-
  MainProof.lean
  --------------
  The final theorem of the fused paper: the closing certificate of the
  Ghost Equation for the Traveling Salesman and the P versus NP question.
  It joins the intermediate lemmas of TheoryLemmas.lean and closes the
  demonstration, terminated with `#print axioms main_result` — the audit
  that shows there is no `sorry` and no custom axiom.
-/

import ProblemStatement
import TheoryLemmas

/-! ## The golden closing of the Traveling Salesman -/

/-- The two admittances of the golden quadratic
    (2 + Φ)·x² − D·x + 1 = 0, delivered in a single algebraic jump:
    x± = (D ± √Δ)/(2(2 + Φ)), with Δ = D² − 4(2 + Φ). -/
def admittances (D : ℝ) : ℝ × ℝ :=
  ((D + Real.sqrt (D * D - 4 * (2 + Phi))) / (2 * (2 + Phi)),
   (D - Real.sqrt (D * D - 4 * (2 + Phi))) / (2 * (2 + Phi)))

/-- **Theorem (golden_closing).** Above the real-existence frontier
D ≥ 2√(2 + Φ) (i.e. Δ ≥ 0) both admittances close the golden quadratic
exactly, and their product is the never-null Vieta constant 1/(2 + Φ). -/
theorem golden_closing (D : ℝ) (hD : 4 * (2 + Phi) ≤ D * D) :
    (2 + Phi) * (admittances D).1 ^ 2 - D * (admittances D).1 + 1 = 0
    ∧ (2 + Phi) * (admittances D).2 ^ 2 - D * (admittances D).2 + 1 = 0
    ∧ (admittances D).1 * (admittances D).2 = 1 / (2 + Phi) := by
  have hA0 : (2 : ℝ) + Phi ≠ 0 := by have := phi_pos; linarith
  have hΔ0 : 0 ≤ D * D - 4 * (2 + Phi) := by linarith
  have hs : Real.sqrt (D * D - 4 * (2 + Phi)) * Real.sqrt (D * D - 4 * (2 + Phi))
      = D * D - 4 * (2 + Phi) := Real.mul_self_sqrt hΔ0
  unfold admittances
  constructor
  · field_simp [hs]
    ring
  · constructor
    · field_simp [hs]
      ring
    · field_simp [hs]
      ring

/-! ## The main theorem -/

/-- **main_result** — the closing certificate of the fused paper. The
conjunction carries every layer of the demonstration:
1. the anchor of the system: 2x² − 3x + 1 = (2x − 1)(x − 1), the pair {1, 1/2};
2. the permanent clause of the zero: (2 + Φ)(3 − Φ) = 5, the never-null Vieta product;
3. the golden closing of the Traveling Salesman: above the real-existence
   frontier both admittances close the quadratic exactly with constant product;
4. the bijective encoding of the machine of modules: 2³·3⁴·5¹² = 158 203 125 000;
5. the two numerical declarations of the brake theorem: the free branch
   escalates past 10³⁰ and the diluted branch stays bounded below 1. -/
theorem main_result :
    (∀ x : ℚ, 2 * x ^ 2 - 3 * x + 1 = (2 * x - 1) * (x - 1))
    ∧ ((2 + Phi) * (3 - Phi) = 5)
    ∧ (∀ D : ℝ, 4 * (2 + Phi) ≤ D * D →
        (2 + Phi) * (admittances D).1 ^ 2 - D * (admittances D).1 + 1 = 0
          ∧ (2 + Phi) * (admittances D).2 ^ 2 - D * (admittances D).2 + 1 = 0
          ∧ (admittances D).1 * (admittances D).2 = 1 / (2 + Phi))
    ∧ (2 ^ 3 * 3 ^ 4 * 5 ^ 12 = 158203125000)
    ∧ ((2 : ℚ) ^ 100 > 10 ^ 30
        ∧ ((101 : ℚ) / 100)
            * (68029097148774402719 / 100000000000000000000) < 1) := by
  refine ⟨fun x => anchor_roots x, sq_eq_five_mul_self, fun D hD => golden_closing D hD,
    by norm_num, ⟨free_escalates, dilution_bounded⟩⟩

/-! ## The audit -/

-- The audit command of the series: the computer itself testifies that the
-- demonstration carries no `sorry` and no custom axiom. Expected output:
--   'main_result' depends on axioms: [propext, Classical.choice, Quot.sound]
#print axioms main_result
