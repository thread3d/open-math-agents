import OMAReductions.R_oeis_a257497_R1
import Mathlib

open OMA.S_oeis_a257497

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a257497_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000 < n → n = 3001 → ((0 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({1, 54, 84, 87, 109, 174, 252, 344, 1234, 1439, 2924} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 3000 < n → n ≠ 3001 → ((0 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({1, 54, 84, 87, 109, 174, 252, 344, 1234, 1439, 2924} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a257497_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a257497_R1_H2_R1
