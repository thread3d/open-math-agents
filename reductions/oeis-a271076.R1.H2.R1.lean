import OMAReductions.R_oeis_a271076_R1
import Mathlib

open OMA.S_oeis_a271076

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a271076_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 10000 < n → n = 10001 → (0 < a n ∧ (a n = 1 → n ∈ ({1, 8, 9, 10, 11, 13, 14, 15, 16, 23, 24, 38, 39, 61, 76, 77, 104, 118, 188, 214, 229} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 10000 < n → n ≠ 10001 → (0 < a n ∧ (a n = 1 → n ∈ ({1, 8, 9, 10, 11, 13, 14, 15, 16, 23, 24, 38, 39, 61, 76, 77, 104, 118, 188, 214, 229} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a271076_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 10001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a271076_R1_H2_R1
