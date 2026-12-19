import OMAReductions.R_mo_507347_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_507347_R1_H1_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → ∀ n : ℕ, |∫ x, (OMA.S_mo_507347.H (2 * k) x) ^ (n + 2) ∂(ProbabilityTheory.gaussianReal 0 1)| ≤ ((n : ℝ) + 1) ^ (k * (n + 2))
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → ∀ n : ℕ, |∫ x, (OMA.S_mo_507347.H (2 * k) x) ^ (n + 2) ∂(ProbabilityTheory.gaussianReal 0 1)| ≤ ((n : ℝ) + 1) ^ (k * (n + 2))
theorem main : H1 → H2 → OMA.R_mo_507347_R1_H1_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_mo_507347_R1_H1_R1_H2_R1
