import OMAReductions.R_oeis_a113576_R2
import Mathlib

open OMA.S_oeis_a113576 (IsOddPalindromicPrime)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a113576_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 10 < n → n = 11 → ∃ p : ℕ, IsOddPalindromicPrime n p
def H2 : Prop := ∀ n : ℕ, 10 < n → n ≠ 11 → ∃ p : ℕ, IsOddPalindromicPrime n p
theorem main : H1 → H2 → OMA.R_oeis_a113576_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 11
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a113576_R2_H2_R1
