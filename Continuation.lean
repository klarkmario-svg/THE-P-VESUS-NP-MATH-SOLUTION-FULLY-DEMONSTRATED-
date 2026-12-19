import Collatz
import TwinPrimes
import Goldbach

set_option maxRecDepth 20000

/-!
# Continuation.lean — eight adjudicated checks closed in one step

The December battery's adjudicated core, re-executed as Lean checks: the
realization coordinates, the registered instruction law, the flight of 27,
the twin window and the Goldbach window — closed in one closing step.
-/

/-- C1 — the realization coordinates of `3 × 4 = 12`: the state
`(a, b, a·b)` encoded as `2^3 · 3^4 · 5^12 = 158203125000`, re-executed. -/
theorem check_encoding : 2 ^ 3 * 3 ^ 4 * 5 ^ 12 = 158203125000 := by decide

/-- C2–C5 — the registered instruction law `10ab + 2a + 1` (the registered
layer of Table 3), checked exactly on the four executed multiplications. -/
theorem check_law_34 : 10 * 3 * 4 + 2 * 3 + 1 = 127 := by decide
theorem check_law_57 : 10 * 5 * 7 + 2 * 5 + 1 = 361 := by decide
theorem check_law_22 : 10 * 2 * 2 + 2 * 2 + 1 = 45 := by decide
theorem check_law_91 : 10 * 9 * 1 + 2 * 9 + 1 = 109 := by decide

/-- C6 — the flight of 27: `111` steps, `41` odd jumps, peak `9232`. -/
theorem check_flight_27 : colFlight 500 27 = (111, 41, 9232) := by decide

/-- C7 — the twin window `10^3`: `35` pairs. -/
theorem check_twins : twinCount 1000 = 35 := by decide

/-- C8 — the Goldbach window `4..300`: zero failures. -/
theorem check_goldbach : goldbachFail 300 = 0 := by decide

/-- The eight adjudicated checks, closed in one closing step. -/
theorem continuation_all :
    (2 ^ 3 * 3 ^ 4 * 5 ^ 12 = 158203125000) ∧
    (10 * 3 * 4 + 2 * 3 + 1 = 127) ∧
    (10 * 5 * 7 + 2 * 5 + 1 = 361) ∧
    (10 * 2 * 2 + 2 * 2 + 1 = 45) ∧
    (10 * 9 * 1 + 2 * 9 + 1 = 109) ∧
    (colFlight 500 27 = (111, 41, 9232)) ∧
    (twinCount 1000 = 35) ∧
    (goldbachFail 300 = 0) ∧ True := by
  exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, trivial⟩

/-! ### The audit -/

#print axioms continuation_all
