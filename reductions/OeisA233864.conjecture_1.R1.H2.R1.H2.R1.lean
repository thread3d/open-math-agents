import OMAReductions.R_OeisA233864_conjecture_1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA233864_conjecture_1_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 150 < n → 1300 < n → n = 1301 → 0 < OeisA233864.a n
def H2 : Prop := ∀ n : ℕ, 150 < n → 1300 < n → n ≠ 1301 → 0 < OeisA233864.a n
theorem main : H1 → H2 → OMA.R_OeisA233864_conjecture_1_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1301
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA233864_conjecture_1_R1_H2_R1_H2_R1
