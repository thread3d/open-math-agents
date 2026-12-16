import OMAReductions.R_LegendreConjecture_legendre_conjecture_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_LegendreConjecture_legendre_conjecture_R1_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1001 → (Nat.log 2 ((n + 1) ^ 2) : ℝ) * Real.log ((n + 1 : ℕ) : ℝ) < ∑ k ∈ Finset.Icc (n ^ 2 + 1) (n ^ 2 + 2 * n), ArithmeticFunction.vonMangoldt k
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1001 → (Nat.log 2 ((n + 1) ^ 2) : ℝ) * Real.log ((n + 1 : ℕ) : ℝ) < ∑ k ∈ Finset.Icc (n ^ 2 + 1) (n ^ 2 + 2 * n), ArithmeticFunction.vonMangoldt k
theorem main : H1 → H2 → OMA.R_LegendreConjecture_legendre_conjecture_R1_H2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_LegendreConjecture_legendre_conjecture_R1_H2_R1_H2_R1_H2_R1
