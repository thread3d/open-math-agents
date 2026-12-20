import OMAReductions.R_oeis_a378143_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a378143_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 13 < n → (10 ^ (2 ^ n) + 1).Prime → n = 14 → (4 ^ (2 ^ n) + 1).Prime ∨ (6 ^ (2 ^ n) + 1).Prime
def H2 : Prop := ∀ n : ℕ, 13 < n → (10 ^ (2 ^ n) + 1).Prime → n ≠ 14 → (4 ^ (2 ^ n) + 1).Prime ∨ (6 ^ (2 ^ n) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a378143_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 14
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a378143_R2_H2_R1
