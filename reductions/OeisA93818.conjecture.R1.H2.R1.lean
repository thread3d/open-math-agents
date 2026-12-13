import OMAReductions.R_OeisA93818_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA93818_conjecture_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, 13 < p → p = 14 → ∃ n > 0, OeisA93818.a n = p
def H2 : Prop := ∀ p : ℕ, 13 < p → p ≠ 14 → ∃ n > 0, OeisA93818.a n = p
theorem main : H1 → H2 → OMA.R_OeisA93818_conjecture_R1.H2 := by
  intro hA hB p
  intro h1
  by_cases h : p = 14
  · exact hA p h1 h
  · exact hB p h1 h
end OMA.R_OeisA93818_conjecture_R1_H2_R1
