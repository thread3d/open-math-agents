import OMAReductions.R_oeis_a062964_R2
import Mathlib

open OMA.S_oeis_a062964

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a062964_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 17 ≤ n → n = 17 → 0 < Real.pi * (16:ℝ)^(n-1) - (x n : ℝ) ∧ Real.pi * (16:ℝ)^(n-1) - (x n : ℝ) < 1/16
def H2 : Prop := ∀ n : ℕ, 17 ≤ n → n ≠ 17 → 0 < Real.pi * (16:ℝ)^(n-1) - (x n : ℝ) ∧ Real.pi * (16:ℝ)^(n-1) - (x n : ℝ) < 1/16
theorem main : H1 → H2 → OMA.R_oeis_a062964_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 17
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a062964_R2_H1_R1
