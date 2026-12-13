import OMAReductions.R_OeisA214497_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA214497_conjecture_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 11 < n → n = 12 → (OeisA214497.a n).isSome
def H2 : Prop := ∀ n : ℕ, 11 < n → n ≠ 12 → (OeisA214497.a n).isSome
theorem main : H1 → H2 → OMA.R_OeisA214497_conjecture_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 12
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA214497_conjecture_R1_H2_R1
