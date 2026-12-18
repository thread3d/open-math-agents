import OMAReductions.R_OeisA243512_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA243512_conjecture_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → p = 2 → (OeisA243512.a (p + 1) ≠ 0 ∧ (5 ≤ p → OeisA243512.a ((p + 3) / 2) ≠ 0))
def H2 : Prop := ∀ p : ℕ, p.Prime → p ≠ 2 → (OeisA243512.a (p + 1) ≠ 0 ∧ (5 ≤ p → OeisA243512.a ((p + 3) / 2) ≠ 0))
theorem main : H1 → H2 → OMA.R_OeisA243512_conjecture_R1.H1 := by
  intro hA hB p
  intro h1
  by_cases h : p = 2
  · exact hA p h1 h
  · exact hB p h1 h
end OMA.R_OeisA243512_conjecture_R1_H1_R1
