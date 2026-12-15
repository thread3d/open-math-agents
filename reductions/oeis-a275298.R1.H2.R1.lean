import OMAReductions.R_oeis_a275298_R1
import Mathlib

open OMA.S_oeis_a275298

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a275298_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 10000 < n → n = 10001 → (0 < a n ∧ (a n = 1 → n ∈ ({1, 3, 4, 7, 8, 12, 16, 23, 24, 40, 47, 71, 167, 311, 599} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 10000 < n → n ≠ 10001 → (0 < a n ∧ (a n = 1 → n ∈ ({1, 3, 4, 7, 8, 12, 16, 23, 24, 40, 47, 71, 167, 311, 599} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a275298_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 10001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a275298_R1_H2_R1
