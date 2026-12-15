import OMAReductions.R_Idoneal_idoneal_numbers_completeness_R1
import Mathlib

open ArithmeticFunction Finset Idoneal

/-! Split at the least admissible value. -/

namespace OMA.R_Idoneal_idoneal_numbers_completeness_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n < 10 ^ 8 → n ∉ Idoneal.knownIdonealNumbers → n = 1 → ∃ a b c : ℕ, 0 < a ∧ a < b ∧ b < c ∧ n = a * b + b * c + a * c
def H2 : Prop := ∀ n : ℕ, 0 < n → n < 10 ^ 8 → n ∉ Idoneal.knownIdonealNumbers → n ≠ 1 → ∃ a b c : ℕ, 0 < a ∧ a < b ∧ b < c ∧ n = a * b + b * c + a * c
theorem main : H1 → H2 → OMA.R_Idoneal_idoneal_numbers_completeness_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_Idoneal_idoneal_numbers_completeness_R1_H2_R1
