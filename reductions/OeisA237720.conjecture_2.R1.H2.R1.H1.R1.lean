import OMAReductions.R_OeisA237720_conjecture_2_R1_H2_R1
import Mathlib

open OeisA237720

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA237720_conjecture_2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, n ≤ 123 → a n = 1 → n = 0 → n = 6 ∨ n = 23 ∨ n = 24 ∨ (111 ≤ n ∧ n ≤ 120)
def H2 : Prop := ∀ n : ℕ, n ≤ 123 → a n = 1 → n ≠ 0 → n = 6 ∨ n = 23 ∨ n = 24 ∨ (111 ≤ n ∧ n ≤ 120)
theorem main : H1 → H2 → OMA.R_OeisA237720_conjecture_2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 0
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA237720_conjecture_2_R1_H2_R1_H1_R1
