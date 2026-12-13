import OMAReductions.R_oeis_a000215_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000215_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 33 ≤ n → n = 33 → ¬ (2 ^ (2 ^ n) + 1).Prime
def H2 : Prop := ∀ n : ℕ, 33 ≤ n → n ≠ 33 → ¬ (2 ^ (2 ^ n) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a000215_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 33
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a000215_R2_H2_R1
