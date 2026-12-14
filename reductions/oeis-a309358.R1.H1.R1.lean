import OMAReductions.R_oeis_a309358_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a309358_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 10 ≤ t → t = 10 → ¬ (10 ^ 2 ^ t + 1).Prime
def H2 : Prop := ∀ t : ℕ, 10 ≤ t → t ≠ 10 → ¬ (10 ^ 2 ^ t + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a309358_R1.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 10
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a309358_R1_H1_R1
