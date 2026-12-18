import OMAReductions.R_oeis_a176934_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a176934_R2_H2_R1

def H1 : Prop := ∀ j : ℕ, 3 ≤ j → j = 3 → ¬ (7 ^ 2 ^ j + 10 ^ 2 ^ j).Prime
def H2 : Prop := ∀ j : ℕ, 3 ≤ j → j ≠ 3 → ¬ (7 ^ 2 ^ j + 10 ^ 2 ^ j).Prime
theorem main : H1 → H2 → OMA.R_oeis_a176934_R2.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 3
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_oeis_a176934_R2_H2_R1
