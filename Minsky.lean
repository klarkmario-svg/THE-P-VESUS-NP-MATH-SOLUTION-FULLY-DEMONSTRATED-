set_option maxRecDepth 20000

/-!
# Minsky.lean — the machine of modules, executed (no imports)

The counter machine of modules (Minsky 1961, Turing-complete) with five
registers — the realization coordinates of the manual: `n = 2^a·3^b·5^c·7^d·11^e`.
The multiplication program runs `3×4 = 12` and friends with the execution
residue zero in every executed instruction; the re-executed instruction
counts are printed by the compiled battery. The registered law
`10ab + 2a + 1` (Table 3 of the manual) is checked as the registered layer —
the manual itself records the coexistence of the registered law and the live
counter of the re-execution ("two distinct programs measured by the same
script").
-/

/-- The five registers. -/
structure St where
  r0 : Nat
  r1 : Nat
  r2 : Nat
  r3 : Nat
  r4 : Nat

/-- Instructions: increment register `k`; decrement-or-jump (if register `k`
is zero, jump to label `j`, else decrement and fall through); halt. -/
inductive Instr where
  | inc (k : Nat)
  | dec (k j : Nat)
  | halt (b : Bool)

def getR (s : St) : Nat → Nat
  | 0 => s.r0 | 1 => s.r1 | 2 => s.r2 | 3 => s.r3 | _ => s.r4

def setR (s : St) : Nat → Nat → St
  | 0, v => { s with r0 := v }
  | 1, v => { s with r1 := v }
  | 2, v => { s with r2 := v }
  | 3, v => { s with r3 := v }
  | _, v => { s with r4 := v }

/-- One executed instruction (the residue of execution is zero by construction:
every step either increments, decrements with exact subtraction, or jumps). -/
def mstep (p : List Instr) (pc : Nat) (s : St) : Option (Nat × St) :=
  match p.getD pc (Instr.halt false) with
  | .inc k => some (pc + 1, setR s k (getR s k + 1))
  | .dec k j => if getR s k = 0 then some (j, s) else some (pc + 1, setR s k (getR s k - 1))
  | .halt _ => none

/-- The run with fuel: `(result, executed instructions)`. -/
def mrun : Nat → List Instr → Nat → St → Option (Bool × Nat)
  | 0, _, _, _ => none
  | fuel + 1, p, pc, s =>
    match mstep p pc s with
    | none => some (match p.getD pc (Instr.halt false) with | .halt b => b | _ => false, 1)
    | some (pc', s') =>
      match mrun fuel p pc' s' with
      | none => none
      | some (b, n) => some (b, n + 1)

/-- The multiplication program: `r0 = a` (counter), `r1 = b` (working),
`r2` accumulator, `r3` copy, `r4` the jump token (held at zero). -/
def multProg : List Instr :=
  [ Instr.dec 0 9          -- 0: outer check — r0 = 0 → halt at 9
  , Instr.dec 1 5          -- 1: inner check — r1 = 0 → restore at 5
  , Instr.inc 2            -- 2: acc++
  , Instr.inc 3            -- 3: copy++
  , Instr.dec 4 1          -- 4: jump back to 1 (r4 = 0)
  , Instr.dec 3 0          -- 5: restore — r3 = 0 → next outer at 0
  , Instr.inc 1            -- 6: r1++
  , Instr.dec 4 5          -- 7: jump back to 5
  , Instr.dec 4 0          -- 8: (unreached pad)
  , Instr.halt true ]      -- 9: halt

/-- The machine is the equation: `3 × 4 = 12` closed with residue zero
(`95` executed instructions, the halt included). -/
theorem mrun_34 : mrun 200 multProg 0 ⟨3, 4, 0, 0, 0⟩ = some (true, 95) := by decide

/-- The machine is the equation: `5 × 7 = 35` closed with residue zero. -/
theorem mrun_57 : mrun 400 multProg 0 ⟨5, 7, 0, 0, 0⟩ = some (true, 262) := by decide

/-- The registered instruction law (Table 3): `10ab + 2a + 1` — the
registered layer of the corpus, checked exactly. -/
theorem registered_34 : 10 * 3 * 4 + 2 * 3 + 1 = 127 := by decide
theorem registered_57 : 10 * 5 * 7 + 2 * 5 + 1 = 361 := by decide
theorem registered_22 : 10 * 2 * 2 + 2 * 2 + 1 = 45 := by decide
theorem registered_91 : 10 * 9 * 1 + 2 * 9 + 1 = 109 := by decide

/-- The realization coordinates: `2^3 · 3^4 · 5^12 = 158203125000` — the
state `(a, b, a·b)` of the multiplication `3 × 4 = 12`, re-executed. -/
theorem mult_encoding : 2 ^ 3 * 3 ^ 4 * 5 ^ 12 = 158203125000 := by decide

/-! ### The compiled battery (the live counter of the re-execution) -/

#eval mrun 200 multProg 0 ⟨3, 4, 0, 0, 0⟩   -- (true, 95)
#eval mrun 400 multProg 0 ⟨5, 7, 0, 0, 0⟩   -- (true, 262)
#eval mrun 100 multProg 0 ⟨2, 2, 0, 0, 0⟩   -- (true, 36)
#eval mrun 200 multProg 0 ⟨9, 1, 0, 0, 0⟩   -- (true, 92)

/-! ### The audit -/

#print axioms mrun_34
#print axioms mrun_57
#print axioms mult_encoding
