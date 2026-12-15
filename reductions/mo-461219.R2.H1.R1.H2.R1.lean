import OMAReductions.R_mo_461219_R2_H1_R1
import Mathlib

open ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_mo_461219_R2_H1_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → 2 * k ≤ (sigma 1 (2 ^ (k + 1) - 1)).factorization 2 + (sigma 1 (2 ^ (k + 1) + 1)).factorization 2 → k = 2 → (2 ^ (k + 1) - 1).Prime
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → 2 * k ≤ (sigma 1 (2 ^ (k + 1) - 1)).factorization 2 + (sigma 1 (2 ^ (k + 1) + 1)).factorization 2 → k ≠ 2 → (2 ^ (k + 1) - 1).Prime
theorem main : H1 → H2 → OMA.R_mo_461219_R2_H1_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 2
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_mo_461219_R2_H1_R1_H2_R1
