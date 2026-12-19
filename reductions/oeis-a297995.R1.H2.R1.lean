import OMAReductions.R_oeis_a297995_R1
import Mathlib

open OMA.S_oeis_a297995

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a297995_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 100000 < n → n = 100001 → (0 < a n ∧ (a n = 1 → n ∈ ({1, 398, 496, 498, 500, 1507, 6419, 7843, 7983, 8688, 8947, 9175, 9251, 12923, 12976, 48381} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 100000 < n → n ≠ 100001 → (0 < a n ∧ (a n = 1 → n ∈ ({1, 398, 496, 498, 500, 1507, 6419, 7843, 7983, 8688, 8947, 9175, 9251, 12923, 12976, 48381} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a297995_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 100001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a297995_R1_H2_R1
