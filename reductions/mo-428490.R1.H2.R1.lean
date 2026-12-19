import OMAReductions.R_mo_428490_R1
import Mathlib

open OMA.S_mo_428490 (V N S idx test)
open Function

/-! Split at the least admissible value. -/

namespace OMA.R_mo_428490_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 31 < p → p = 37 → (test 2 7 3 (p : ℤ) p → (N 2 p).natAbs.Prime) ∧ (test (-2) 7 3 (p : ℤ) p → (N (-2) p).natAbs.Prime) ∧ (test 3 52 4 (N 3 p) p → (N 3 p).natAbs.Prime) ∧ (test (-3) 52 4 (N (-3) p) p → (N (-3) p).natAbs.Prime)
def H2 : Prop := ∀ p : ℕ, p.Prime → 31 < p → p ≠ 37 → (test 2 7 3 (p : ℤ) p → (N 2 p).natAbs.Prime) ∧ (test (-2) 7 3 (p : ℤ) p → (N (-2) p).natAbs.Prime) ∧ (test 3 52 4 (N 3 p) p → (N 3 p).natAbs.Prime) ∧ (test (-3) 52 4 (N (-3) p) p → (N (-3) p).natAbs.Prime)
theorem main : H1 → H2 → OMA.R_mo_428490_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 37
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_mo_428490_R1_H2_R1
