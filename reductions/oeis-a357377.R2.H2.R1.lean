import OMAReductions.R_oeis_a357377_R2
import Mathlib

open OMA.S_oeis_a357377

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a357377_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 116 ≤ n → n = 116 → a n ≠ n
def H2 : Prop := ∀ n : ℕ, 116 ≤ n → n ≠ 116 → a n ≠ n
theorem main : H1 → H2 → OMA.R_oeis_a357377_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 116
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a357377_R2_H2_R1
