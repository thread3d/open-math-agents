import OMAReductions.R_oeis_a083863_R2
import Mathlib

open OMA.S_oeis_a083863 (b)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a083863_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 ^ 13 ≤ n → n = 1594323 → ∃ k : ℕ, ∃ m : ℤ, b n k = (m : ℚ)
def H2 : Prop := ∀ n : ℕ, 3 ^ 13 ≤ n → n ≠ 1594323 → ∃ k : ℕ, ∃ m : ℤ, b n k = (m : ℚ)
theorem main : H1 → H2 → OMA.R_oeis_a083863_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1594323
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a083863_R2_H2_R1
