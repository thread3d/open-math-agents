import OMAReductions.R_OeisA236511_conjecture_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA236511_conjecture_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1075 < n → n ≤ 50000 → n = 1076 → 0 < OeisA236511.a n
def H2 : Prop := ∀ n : ℕ, 1075 < n → n ≤ 50000 → n ≠ 1076 → 0 < OeisA236511.a n
theorem main : H1 → H2 → OMA.R_OeisA236511_conjecture_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1076
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA236511_conjecture_R2_H1_R1
