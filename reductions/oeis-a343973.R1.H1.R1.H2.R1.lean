import OMAReductions.R_oeis_a343973_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a343973_R1_H1_R1_H2_R1

def H1 : Prop := ∀ j : ℕ, 4999 < j → (3 * 2 ^ j + 1).Prime → j = 5000 → ¬ (3 * 2 ^ (j + 1) + 1).Prime
def H2 : Prop := ∀ j : ℕ, 4999 < j → (3 * 2 ^ j + 1).Prime → j ≠ 5000 → ¬ (3 * 2 ^ (j + 1) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a343973_R1_H1_R1.H2 := by
  intro hA hB j
  intro h1
  intro h2
  by_cases h : j = 5000
  · exact hA j h1 h2 h
  · exact hB j h1 h2 h
end OMA.R_oeis_a343973_R1_H1_R1_H2_R1
