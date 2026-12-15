import OMAReductions.R_OeisA219791_conjecture_1_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA219791_conjecture_1_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, n > 0 → n ≠ 1 → n ≠ 6 → n ≠ 16 → n ≠ 24 → 500 < n → n ≤ 10000000 → n = 501 → 0 < OeisA219791.a n
def H2 : Prop := ∀ n : ℕ, n > 0 → n ≠ 1 → n ≠ 6 → n ≠ 16 → n ≠ 24 → 500 < n → n ≤ 10000000 → n ≠ 501 → 0 < OeisA219791.a n
theorem main : H1 → H2 → OMA.R_OeisA219791_conjecture_1_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  intro h6
  intro h7
  by_cases h : n = 501
  · exact hA n h1 h2 h3 h4 h5 h6 h7 h
  · exact hB n h1 h2 h3 h4 h5 h6 h7 h
end OMA.R_OeisA219791_conjecture_1_R1_H1_R1_H2_R1
