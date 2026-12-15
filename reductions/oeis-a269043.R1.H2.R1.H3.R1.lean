import OMAReductions.R_oeis_a269043_R1_H2_R1
import Mathlib

open OMA.S_oeis_a269043

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a269043_R1_H2_R1_H3_R1

def H1 : Prop := ∀ m : ℕ, 688383 ≤ m → m = 688383 → (prime m : ℝ) ≤ (m : ℝ) * (Real.log m + Real.log (Real.log m) - 1 + (Real.log (Real.log m) - 2) / Real.log m)
def H2 : Prop := ∀ m : ℕ, 688383 ≤ m → m ≠ 688383 → (prime m : ℝ) ≤ (m : ℝ) * (Real.log m + Real.log (Real.log m) - 1 + (Real.log (Real.log m) - 2) / Real.log m)
theorem main : H1 → H2 → OMA.R_oeis_a269043_R1_H2_R1.H3 := by
  intro hA hB m
  intro h1
  by_cases h : m = 688383
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a269043_R1_H2_R1_H3_R1
