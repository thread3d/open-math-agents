import OMAReductions.R_OeisA189286_conjecture_3_R1
import Mathlib

open OeisA189286

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA189286_conjecture_3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → ∃ m : ℤ, a n = 8 * m
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → ∃ m : ℤ, a n = 8 * m
theorem main : H1 → H2 → OMA.R_OeisA189286_conjecture_3_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA189286_conjecture_3_R1_H1_R1
