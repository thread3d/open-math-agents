import OMAReductions.R_mo_321773_R1
import Mathlib

open OMA.S_mo_321773 (op period1 rows)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_321773_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → 8 ∣ n → n = 8 → 0 < period1 n ∧ 4 ∣ period1 n
def H2 : Prop := ∀ n : ℕ, 0 < n → 8 ∣ n → n ≠ 8 → 0 < period1 n ∧ 4 ∣ period1 n
theorem main : H1 → H2 → OMA.R_mo_321773_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 8
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mo_321773_R1_H1_R1
