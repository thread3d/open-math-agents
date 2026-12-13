import OMAReductions.R_oeis_a000215_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000215_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 20 ≤ n → n = 20 → ¬ (2 ^ (2 ^ n) + 1).Prime
def H2 : Prop := ∀ n : ℕ, 20 ≤ n → n ≠ 20 → ¬ (2 ^ (2 ^ n) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a000215_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 20
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a000215_R1_H1_R1
