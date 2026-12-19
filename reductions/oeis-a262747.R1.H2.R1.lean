import OMAReductions.R_oeis_a262747_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a262747_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 250 < n → n = 251 → (0 < OMA.S_oeis_a262747.a n ∧ (OMA.S_oeis_a262747.a n = 1 → n ∈ ({1, 3, 4, 5, 8, 13, 16, 23, 32, 35, 39, 68, 75, 96, 215, 219, 243, 363, 471, 723, 759, 923, 1443, 1551, 1839, 2739, 2883} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 250 < n → n ≠ 251 → (0 < OMA.S_oeis_a262747.a n ∧ (OMA.S_oeis_a262747.a n = 1 → n ∈ ({1, 3, 4, 5, 8, 13, 16, 23, 32, 35, 39, 68, 75, 96, 215, 219, 243, 363, 471, 723, 759, 923, 1443, 1551, 1839, 2739, 2883} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a262747_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 251
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a262747_R1_H2_R1
