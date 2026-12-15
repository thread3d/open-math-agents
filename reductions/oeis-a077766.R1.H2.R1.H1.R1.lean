import OMAReductions.R_oeis_a077766_R1_H2_R1
import Mathlib

open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a077766_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 500 < n → n = 501 → 2 * (Real.log ((n : ℝ) + 1)) ^ 2 ≤ ∑ m ∈ Finset.Ioo (n ^ 2) ((n + 1) ^ 2), ArithmeticFunction.vonMangoldt m
def H2 : Prop := ∀ n : ℕ, 500 < n → n ≠ 501 → 2 * (Real.log ((n : ℝ) + 1)) ^ 2 ≤ ∑ m ∈ Finset.Ioo (n ^ 2) ((n + 1) ^ 2), ArithmeticFunction.vonMangoldt m
theorem main : H1 → H2 → OMA.R_oeis_a077766_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 501
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a077766_R1_H2_R1_H1_R1
