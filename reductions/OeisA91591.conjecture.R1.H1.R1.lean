import OMAReductions.R_OeisA91591_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA91591_conjecture_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 122 < n → n ≤ 400 → n = 123 → OeisA91591.a n > 0
def H2 : Prop := ∀ n : ℕ, 122 < n → n ≤ 400 → n ≠ 123 → OeisA91591.a n > 0
theorem main : H1 → H2 → OMA.R_OeisA91591_conjecture_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 123
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA91591_conjecture_R1_H1_R1
