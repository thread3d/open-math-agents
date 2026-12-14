import OMAReductions.R_OeisA69923_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA69923_conjecture_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n ≤ 250 → n = 1 → 1 ≤ OeisA69923.a n
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≤ 250 → n ≠ 1 → 1 ≤ OeisA69923.a n
theorem main : H1 → H2 → OMA.R_OeisA69923_conjecture_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA69923_conjecture_R1_H1_R1
