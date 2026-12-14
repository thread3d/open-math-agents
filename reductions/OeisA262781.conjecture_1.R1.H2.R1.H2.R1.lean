import OMAReductions.R_OeisA262781_conjecture_1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA262781_conjecture_1_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 150 < n → 1000 < n → n = 1001 → 0 < OeisA262781.a n
def H2 : Prop := ∀ n : ℕ, 150 < n → 1000 < n → n ≠ 1001 → 0 < OeisA262781.a n
theorem main : H1 → H2 → OMA.R_OeisA262781_conjecture_1_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA262781_conjecture_1_R1_H2_R1_H2_R1
