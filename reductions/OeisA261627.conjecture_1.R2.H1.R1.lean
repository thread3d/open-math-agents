import OMAReductions.R_OeisA261627_conjecture_1_R2
import Mathlib

open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA261627_conjecture_1_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 6 < n → n ≤ 1000000000 → n = 7 → 0 < OeisA261627.a n
def H2 : Prop := ∀ n : ℕ, 6 < n → n ≤ 1000000000 → n ≠ 7 → 0 < OeisA261627.a n
theorem main : H1 → H2 → OMA.R_OeisA261627_conjecture_1_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 7
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA261627_conjecture_1_R2_H1_R1
