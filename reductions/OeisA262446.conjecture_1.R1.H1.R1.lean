import OMAReductions.R_OeisA262446_conjecture_1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA262446_conjecture_1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 < n → n ≤ 3000 → n = 4 → 0 < OeisA262446.a n
def H2 : Prop := ∀ n : ℕ, 3 < n → n ≤ 3000 → n ≠ 4 → 0 < OeisA262446.a n
theorem main : H1 → H2 → OMA.R_OeisA262446_conjecture_1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA262446_conjecture_1_R1_H1_R1
