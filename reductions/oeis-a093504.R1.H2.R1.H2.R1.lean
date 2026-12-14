import OMAReductions.R_oeis_a093504_R1_H2_R1
import Mathlib

open OMA.S_oeis_a093504

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093504_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 500 < k → k = 501 → (Real.log (b k : ℝ)) ^ 2 ≤ (k : ℝ)
def H2 : Prop := ∀ k : ℕ, 500 < k → k ≠ 501 → (Real.log (b k : ℝ)) ^ 2 ≤ (k : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a093504_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 501
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a093504_R1_H2_R1_H2_R1
