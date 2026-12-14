import OMAReductions.R_OeisA234694_conjecture_1_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA234694_conjecture_1_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 9 < n → n ≤ 60 → n = 10 → 0 < OeisA234694.a n
def H2 : Prop := ∀ n : ℕ, 9 < n → n ≤ 60 → n ≠ 10 → 0 < OeisA234694.a n
theorem main : H1 → H2 → OMA.R_OeisA234694_conjecture_1_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 10
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA234694_conjecture_1_R2_H1_R1
