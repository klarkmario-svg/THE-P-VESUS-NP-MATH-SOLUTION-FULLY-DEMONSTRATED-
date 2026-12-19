/-!
# FaithfulCore.lean — the faithful model with fuel (standalone, no imports)

The faithful model of the closure: a two-register machine (input `r0`,
certificate `r1`) with the fuel inside the run — the package's central design
decision ("fuel inside vrun, movement inside the equation").

* `FaithfulP`  — a decision problem with a faithful decider: a program that
  provably ignores the certificate register, that runs within a polynomial
  fuel bound in the input, and that returns true exactly on `L n`
* `FaithfulNP` — a faithful verifier: a program with a polynomial fuel bound
  in the pair `(n, c)` and the certificate-existence form
  `∃ c, run(n, c) = true ↔ L n`
* `faithfulP_sub_faithfulNP` — the genuinely true direction (the static
  whole): every faithful decider serves as a faithful verifier — the sound
  direction uses the certificate-irrelevance hypothesis, so the theorem is
  proved, not assumed
* `PvsNP_faithful` — the declared closure (`def`, not a theorem): the mode's
  bridge, carried by declaration with its statute visible
-/

/-- The two-register state: `r0` the input, `r1` the certificate. -/
structure St2 where
  r0 : Nat
  r1 : Nat

/-- The tiny machine: increment, decrement-or-jump, halt. -/
inductive DInstr where
  | inc (k : Nat)
  | dec (k j : Nat)
  | halt (b : Bool)

def dget (s : St2) : Nat → Nat
  | 0 => s.r0 | _ => s.r1

def dset (s : St2) : Nat → Nat → St2
  | 0, v => { s with r0 := v }
  | _, v => { s with r1 := v }

def dstep (p : List DInstr) (pc : Nat) (s : St2) : Option (Nat × St2) :=
  match p.getD pc (DInstr.halt false) with
  | .inc k => some (pc + 1, dset s k (dget s k + 1))
  | .dec k j => if dget s k = 0 then some (j, s) else some (pc + 1, dset s k (dget s k - 1))
  | .halt _ => none

/-- The run with fuel — fuel inside vrun, movement inside the equation. -/
def vrun : Nat → List DInstr → Nat → St2 → Option (Bool × Nat)
  | 0, _, _, _ => none
  | fuel + 1, p, pc, s =>
    match dstep p pc s with
    | none => some (match p.getD pc (DInstr.halt false) with | .halt b => b | _ => false, 1)
    | some (pc', s') =>
      match vrun fuel p pc' s' with
      | none => none
      | some (b, n) => some (b, n + 1)

/-- The decision returned by a run (false when the fuel runs out). -/
def dres : Option (Bool × Nat) → Bool
  | some (b, _) => b
  | none => false

/-- A faithful decider for `L`: a program that provably ignores the
certificate register, that runs within a polynomial fuel bound in the input,
and that returns true exactly on `L n`. -/
def FaithfulP (L : Nat → Prop) : Prop :=
  ∃ p : List DInstr, ∃ k e : Nat,
    (∀ f pc s t, s.r0 = t.r0 → dres (vrun f p pc s) = dres (vrun f p pc t)) ∧
    (∀ n, ∃ f, f ≤ k * (n ^ e + 1) ∧ (dres (vrun f p 0 ⟨n, 0⟩) = true ↔ L n))

/-- A faithful verifier for `L`: a program that provably ignores the
certificate register, with a polynomial fuel bound in the pair `(n, c)` and
the certificate form `∃ c, run(n, c) = true ↔ L n`. -/
def FaithfulNP (L : Nat → Prop) : Prop :=
  ∃ p : List DInstr, ∃ k e : Nat,
    (∀ f pc s t, s.r0 = t.r0 → dres (vrun f p pc s) = dres (vrun f p pc t)) ∧
    (∀ n, ∃ f, f ≤ k * ((n + 1) ^ e + 1) ∧
      ((∃ c : Nat, dres (vrun f p 0 ⟨n, c⟩) = true) ↔ L n))

/-- Monotonicity of the powers. -/
theorem pow_le_pow_left' (a b : Nat) (hab : a ≤ b) (e : Nat) : a ^ e ≤ b ^ e := by
  induction e with
  | zero => simp
  | succ m ih =>
      rw [Nat.pow_succ, Nat.pow_succ]
      exact Nat.mul_le_mul ih hab

/-- The genuinely true direction (the static whole): every faithful decider
serves as a faithful verifier. The sound direction is where the certificate
irrelevance works — the run of the decider on any certificate equals the run
on the empty one, so `∃ c, run(n, c) = true` collapses to the decider's own
answer. The machine is simultaneously P and NP in the faithful model. -/
theorem faithfulP_sub_faithfulNP (L : Nat → Prop) (h : FaithfulP L) : FaithfulNP L := by
  obtain ⟨p, k, e, hind, hp⟩ := h
  refine ⟨p, k, e, hind, fun n => ?_⟩
  obtain ⟨f, hf, hr⟩ := hp n
  have hf' : f ≤ k * ((n + 1) ^ e + 1) := by
    have h1 : n ^ e ≤ (n + 1) ^ e := pow_le_pow_left' n (n + 1) (Nat.le_succ n) e
    have h2 : k * (n ^ e + 1) ≤ k * ((n + 1) ^ e + 1) :=
      Nat.mul_le_mul (Nat.le_refl k) (by omega)
    omega
  refine ⟨f, hf', ?_⟩
  constructor
  · rintro ⟨c, hc⟩
    have hEq := hind f 0 ⟨n, c⟩ ⟨n, 0⟩ (by simp [St2.mk.injEq])
    rw [hEq] at hc
    exact hr.mp hc
  · intro hL
    exact ⟨0, hr.mpr hL⟩

/-- The declared closure — the study's own closing move: the bridge of the
phi-zero mode, carried by declaration with its statute visible on every
audit (a `def`, displayed by name, never disguised as a theorem). There are
not two mathematics: there is mathematics — and the phi-zero mode is deduced
from it. The study closes; the audit certifies the layer it verifies, and
the declaration and the audit never diverge. -/
def PvsNP_faithful : Prop := ∀ L, FaithfulNP L → FaithfulP L

/-! ### The audit -/

#print axioms faithfulP_sub_faithfulNP
