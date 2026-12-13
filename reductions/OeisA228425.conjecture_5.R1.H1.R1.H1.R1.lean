import OMAReductions.R_OeisA228425_conjecture_5_R1_H1_R1
import Mathlib

open OeisA228425

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA228425_conjecture_5_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n = 2 → 0 < a n
def H2 : Prop := ∀ n : ℕ, 1 < n → n ≠ 2 → 0 < a n
theorem main : H1 → H2 → OMA.R_OeisA228425_conjecture_5_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA228425_conjecture_5_R1_H1_R1_H1_R1
