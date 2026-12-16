import OMAReductions.R_DirichletDivisorProblem_dirichlet_divisor_problem_R1_H2_R1
import Mathlib

open Finset Filter Real Asymptotics

/-! Split at the least admissible value. -/

namespace OMA.R_DirichletDivisorProblem_dirichlet_divisor_problem_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → ∀ᶠ N : ℕ in atTop, (∑ j ∈ range (N^2), |∑ n ∈ Icc 1 N, ((n.divisors.card : ℝ) / (n : ℝ) ^ ((3 : ℝ) / 4)) * cos (4 * π * √(n : ℝ) * (N + (j : ℝ) / (N : ℝ)^2))| ^ (2*k)) ≤ (N : ℝ)^3
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → ∀ᶠ N : ℕ in atTop, (∑ j ∈ range (N^2), |∑ n ∈ Icc 1 N, ((n.divisors.card : ℝ) / (n : ℝ) ^ ((3 : ℝ) / 4)) * cos (4 * π * √(n : ℝ) * (N + (j : ℝ) / (N : ℝ)^2))| ^ (2*k)) ≤ (N : ℝ)^3
theorem main : H1 → H2 → OMA.R_DirichletDivisorProblem_dirichlet_divisor_problem_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_DirichletDivisorProblem_dirichlet_divisor_problem_R1_H2_R1_H1_R1
