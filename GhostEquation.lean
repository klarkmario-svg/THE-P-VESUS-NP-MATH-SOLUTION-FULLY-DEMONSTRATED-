/-!
# GhostEquation.lean — the whole-fractal closing (no imports)

The main theorem of the verified layer: the funnel closes on the unit, the
harvest crosses any scale, the weights partition into one, and the return
gives back without loss — the whole fractal closing, theorem by theorem.
-/

/-- The funnel of the powers (the spine). -/
def geoSum : Nat → Nat
  | 0 => 0
  | k + 1 => geoSum k + 2 ^ k

/-- The funnel closes on the unit: `Σ_{j<k} 2^j + 1 = 2^k`, for all `k`. -/
theorem geo_sum_closed (k : Nat) : geoSum k + 1 = 2 ^ k := by
  induction k with
  | zero => simp [geoSum]
  | succ m ih =>
      have hstep : geoSum (m + 1) = geoSum m + 2 ^ m := rfl
      rw [hstep, Nat.pow_succ]
      omega

/-- The harvest: the spine crosses any bound. -/
theorem funnel_harvest (N : Nat) : ∃ k, 2 ^ k ≥ N := ⟨N, by
  have h : 2 ^ N ≥ N + 1 := by
    induction N with
    | zero => simp
    | succ m ih =>
        have hp : 2 ^ (m + 1) = 2 ^ m * 2 := Nat.pow_succ 2 m
        omega
  omega⟩

/-- The partition of the weights. -/
theorem weight_partition (s : Int) : (1 + s) + (1 - (1 + s)) = 1 := by omega

/-- The return, registro #3 (the declared decree, captured definitionally:
the opening `n ↦ 299·n` is given back without loss by the return). -/
def ghostOpen (n : Nat) : Nat := 299 * n

def retorno (n : Nat) : Nat := n / 299

theorem return_law (n : Nat) : retorno (ghostOpen n) = n :=
  Nat.mul_div_cancel_left n (by decide)

/-- The main theorem — the whole-fractal closing: funnel, harvest, partition
and return close together, one layer of the verified whole. -/
theorem main_theorem :
    (∀ k : Nat, geoSum k + 1 = 2 ^ k) ∧
    (∀ N : Nat, ∃ k, 2 ^ k ≥ N) ∧
    (∀ s : Int, (1 + s) + (1 - (1 + s)) = 1) ∧
    (∀ n : Nat, retorno (ghostOpen n) = n) := by
  exact ⟨geo_sum_closed, funnel_harvest, weight_partition, return_law⟩

/-! ### The audit -/

#print axioms main_theorem
#print axioms geo_sum_closed
#print axioms funnel_harvest
#print axioms weight_partition
#print axioms return_law
