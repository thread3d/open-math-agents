import OMAReductions.R_oeis_a186189_R2
import Mathlib

open OMA.S_oeis_a186189

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a186189_R2_H1_R1

def H1 : Prop := ∀ j : ℕ, 0 < j → j = 1 → (countTwos^[j]) (2 ^ j - 1) ≤ 1
def H2 : Prop := ∀ j : ℕ, 0 < j → j ≠ 1 → (countTwos^[j]) (2 ^ j - 1) ≤ 1
theorem main : H1 → H2 → OMA.R_oeis_a186189_R2.H1 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_oeis_a186189_R2_H1_R1
