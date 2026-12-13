import OMAReductions.R_oeis_a019434_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a019434_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 33 ≤ k → k = 33 → ¬ (2 ^ (2 ^ k) + 1).Prime
def H2 : Prop := ∀ k : ℕ, 33 ≤ k → k ≠ 33 → ¬ (2 ^ (2 ^ k) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a019434_R1.H3 := by
  intro hA hB k
  intro h1
  by_cases h : k = 33
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a019434_R1_H3_R1
