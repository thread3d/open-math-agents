import OMAReductions.R_OeisA195441_conjecture_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA195441_conjecture_R2_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3594641 ≤ n → n = 3594641 → 5 * (Real.log ((n : ℝ) + 1)) ^ 2 * (((n : ℝ) + 1) - Chebyshev.theta n) ≤ (n : ℝ) + 1
def H2 : Prop := ∀ n : ℕ, 3594641 ≤ n → n ≠ 3594641 → 5 * (Real.log ((n : ℝ) + 1)) ^ 2 * (((n : ℝ) + 1) - Chebyshev.theta n) ≤ (n : ℝ) + 1
theorem main : H1 → H2 → OMA.R_OeisA195441_conjecture_R2_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3594641
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA195441_conjecture_R2_H2_R1_H2_R1
