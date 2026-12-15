import OMAReductions.R_mo_290208_R1
import Mathlib

open OMA.S_mo_290208 (Move step cost realizes proposed)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_290208_R1_H2_R1

def H1 : Prop := ∀ (n : ℕ), 5 ≤ n → n = 5 → ∀ (p : Equiv.Perm (Fin (n+1))), IsLeast {k : ℕ | ∃ w : List Move, realizes w p ∧ cost w = k} (proposed p)
def H2 : Prop := ∀ (n : ℕ), 5 ≤ n → n ≠ 5 → ∀ (p : Equiv.Perm (Fin (n+1))), IsLeast {k : ℕ | ∃ w : List Move, realizes w p ∧ cost w = k} (proposed p)
theorem main : H1 → H2 → OMA.R_mo_290208_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 5
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_290208_R1_H2_R1
