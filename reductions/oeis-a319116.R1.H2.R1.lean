import OMAReductions.R_oeis_a319116_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a319116_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → (1 / 2 : ℝ) ^ n < |Real.cos (((n + 1 : ℕ) : ℝ) * Real.arctan (Real.pi / Real.log (Real.pi / 2)))|
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → (1 / 2 : ℝ) ^ n < |Real.cos (((n + 1 : ℕ) : ℝ) * Real.arctan (Real.pi / Real.log (Real.pi / 2)))|
theorem main : H1 → H2 → OMA.R_oeis_a319116_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a319116_R1_H2_R1
