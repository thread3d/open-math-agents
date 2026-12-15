import OMAReductions.R_oeis_a237706_R1
import Mathlib

open OMA.S_oeis_a237706

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a237706_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000 < n → n = 3001 → ((2 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({3, 5, 6, 7, 8, 16, 17, 22, 23, 148, 149} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 3000 < n → n ≠ 3001 → ((2 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({3, 5, 6, 7, 8, 16, 17, 22, 23, 148, 149} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a237706_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a237706_R1_H2_R1
