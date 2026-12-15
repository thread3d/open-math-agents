import OMAReductions.R_OeisA157237_conjecture_R1
import Mathlib

open OeisA157237

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA157237_conjecture_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → a n = 0 → n = 1 → (n ≤ 15 ∨ n = 18 ∨ n = 21 ∨ n = 24 ∨ n = 51 ∨ n = 84 ∨ n = 1011 ∨ n = 59586)
def H2 : Prop := ∀ n : ℕ, 0 < n → a n = 0 → n ≠ 1 → (n ≤ 15 ∨ n = 18 ∨ n = 21 ∨ n = 24 ∨ n = 51 ∨ n = 84 ∨ n = 1011 ∨ n = 59586)
theorem main : H1 → H2 → OMA.R_OeisA157237_conjecture_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA157237_conjecture_R1_H1_R1
