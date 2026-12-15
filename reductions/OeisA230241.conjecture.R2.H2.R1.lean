import OMAReductions.R_OeisA230241_conjecture_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA230241_conjecture_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 7 < n → n % 3 ≠ 0 → ¬ (4 * n - 21).Prime → ¬ (6 * n - 43).Prime → n = 8 → 0 < OeisA230241.a n
def H2 : Prop := ∀ n : ℕ, 7 < n → n % 3 ≠ 0 → ¬ (4 * n - 21).Prime → ¬ (6 * n - 43).Prime → n ≠ 8 → 0 < OeisA230241.a n
theorem main : H1 → H2 → OMA.R_OeisA230241_conjecture_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 8
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_OeisA230241_conjecture_R2_H2_R1
