import OMAReductions.R_oeis_a057702_R2
import Mathlib

open OMA.S_oeis_a057702

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a057702_R2_H3_R1

def H1 : Prop := ∀ n : ℕ, 7038 < n → n = 7039 → ¬ IsA057702 n
def H2 : Prop := ∀ n : ℕ, 7038 < n → n ≠ 7039 → ¬ IsA057702 n
theorem main : H1 → H2 → OMA.R_oeis_a057702_R2.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 7039
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a057702_R2_H3_R1
