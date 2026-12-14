import OMAReductions.R_oeis_a357678_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a357678_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 20 < k → k = 21 → ¬ (10 ^ 2 ^ k + 1).Prime
def H2 : Prop := ∀ k : ℕ, 20 < k → k ≠ 21 → ¬ (10 ^ 2 ^ k + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a357678_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 21
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a357678_R1_H2_R1_H2_R1
