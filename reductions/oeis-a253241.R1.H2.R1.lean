import OMAReductions.R_oeis_a253241_R1
import Mathlib

open OMA.S_oeis_a253241

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a253241_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 25 < k → k = 26 → step^[k] 237 ≠ reverseDigits (step^[k] 237)
def H2 : Prop := ∀ k : ℕ, 25 < k → k ≠ 26 → step^[k] 237 ≠ reverseDigits (step^[k] 237)
theorem main : H1 → H2 → OMA.R_oeis_a253241_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 26
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a253241_R1_H2_R1
