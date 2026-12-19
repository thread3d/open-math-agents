import OMAReductions.R_oeis_a347009_R1
import Mathlib

open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a347009_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → 2 / (n : ℝ) ^ 3 < Int.fract (((n : ℝ) + 3 / 2) * Real.log (n : ℝ) - (n : ℝ) + (1 / 2 : ℝ) * Real.log (2 * Real.pi) + 1 / (12 * (n : ℝ)) + 1 / (n : ℝ) ^ 2)
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → 2 / (n : ℝ) ^ 3 < Int.fract (((n : ℝ) + 3 / 2) * Real.log (n : ℝ) - (n : ℝ) + (1 / 2 : ℝ) * Real.log (2 * Real.pi) + 1 / (12 * (n : ℝ)) + 1 / (n : ℝ) ^ 2)
theorem main : H1 → H2 → OMA.R_oeis_a347009_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a347009_R1_H2_R1
