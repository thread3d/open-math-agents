import OMAReductions.R_oeis_a083125_R2
import Mathlib

open OMA.S_oeis_a083125

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a083125_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → ¬ 10 ∣ k → k = 1 → ∀ d > 0, ∀ B : ℕ, ∃ x > B, x % 10^d = 1 ∧ IsPalindrome (x*k)
def H2 : Prop := ∀ k : ℕ, 0 < k → ¬ 10 ∣ k → k ≠ 1 → ∀ d > 0, ∀ B : ℕ, ∃ x > B, x % 10^d = 1 ∧ IsPalindrome (x*k)
theorem main : H1 → H2 → OMA.R_oeis_a083125_R2.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a083125_R2_H2_R1
