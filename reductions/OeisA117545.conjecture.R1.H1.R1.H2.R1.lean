import OMAReductions.R_OeisA117545_conjecture_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA117545_conjecture_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → n ≤ 300 → n = 101 → ∃ k : ℕ, 0 < k ∧ k ≤ 400 ∧ ((Polynomial.cyclotomic k ℤ).eval (n : ℤ)).natAbs.Prime
def H2 : Prop := ∀ n : ℕ, 100 < n → n ≤ 300 → n ≠ 101 → ∃ k : ℕ, 0 < k ∧ k ≤ 400 ∧ ((Polynomial.cyclotomic k ℤ).eval (n : ℤ)).natAbs.Prime
theorem main : H1 → H2 → OMA.R_OeisA117545_conjecture_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 101
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA117545_conjecture_R1_H1_R1_H2_R1
