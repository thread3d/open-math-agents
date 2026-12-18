import OMAReductions.R_OeisA212496_conjecture_5_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA212496_conjecture_5_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1001 → OeisA212496.b n < 0 ∧ 1 < (n : ℚ) * OeisA212496.b n ^ 2
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1001 → OeisA212496.b n < 0 ∧ 1 < (n : ℚ) * OeisA212496.b n ^ 2
theorem main : H1 → H2 → OMA.R_OeisA212496_conjecture_5_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA212496_conjecture_5_R2_H2_R1
