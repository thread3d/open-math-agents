import OMAReductions.R_OeisA238585_conjecture_2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA238585_conjecture_2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 7 ≤ n → n ≤ 44 → n ∉ ({4, 5, 7, 10, 11, 12, 19, 21, 22, 31, 42, 44} : Set ℕ) → n = 7 → 2 ≤ OeisA238585.a n
def H2 : Prop := ∀ n : ℕ, 7 ≤ n → n ≤ 44 → n ∉ ({4, 5, 7, 10, 11, 12, 19, 21, 22, 31, 42, 44} : Set ℕ) → n ≠ 7 → 2 ≤ OeisA238585.a n
theorem main : H1 → H2 → OMA.R_OeisA238585_conjecture_2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 7
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA238585_conjecture_2_R1_H2_R1_H1_R1
