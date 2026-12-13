import OMAReductions.R_OeisA262403_conjecture_2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA262403_conjecture_2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 727 < n → n = 728 → OeisA262403.a n ≠ 1
def H2 : Prop := ∀ n : ℕ, 727 < n → n ≠ 728 → OeisA262403.a n ≠ 1
theorem main : H1 → H2 → OMA.R_OeisA262403_conjecture_2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 728
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA262403_conjecture_2_R1_H2_R1_H2_R1
