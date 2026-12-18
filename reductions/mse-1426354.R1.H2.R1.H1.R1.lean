import OMAReductions.R_mse_1426354_R1_H2_R1
import Mathlib

open OMA.S_mse_1426354

/-! Split at the least admissible value. -/

namespace OMA.R_mse_1426354_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 5040 → n = 1 → (ArithmeticFunction.sigma 1 n : ℝ) ≤ upperBound n
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 5040 → n ≠ 1 → (ArithmeticFunction.sigma 1 n : ℝ) ≤ upperBound n
theorem main : H1 → H2 → OMA.R_mse_1426354_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mse_1426354_R1_H2_R1_H1_R1
