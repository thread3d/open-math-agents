import OMAReductions.R_oeis_a276830_R1
import Mathlib

open OMA.S_oeis_a276830

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a276830_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 100000 < n → n = 100001 → ((1 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({2, 3, 4, 9, 17, 21, 25, 33, 49, 109, 169, 189, 361, 841, 961, 12769, 19321} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 100000 < n → n ≠ 100001 → ((1 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({2, 3, 4, 9, 17, 21, 25, 33, 49, 109, 169, 189, 361, 841, 961, 12769, 19321} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a276830_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 100001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a276830_R1_H2_R1
