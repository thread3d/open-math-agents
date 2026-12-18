import OMAReductions.R_oeis_a238577_R1
import Mathlib

open OMA.S_oeis_a238577

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a238577_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 300 < n → n = 301 → (0 < a n ∧ (a n = 1 → n = 2 ∨ n = 3 ∨ n = 5 ∨ n = 20))
def H2 : Prop := ∀ n : ℕ, 300 < n → n ≠ 301 → (0 < a n ∧ (a n = 1 → n = 2 ∨ n = 3 ∨ n = 5 ∨ n = 20))
theorem main : H1 → H2 → OMA.R_oeis_a238577_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 301
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a238577_R1_H2_R1
