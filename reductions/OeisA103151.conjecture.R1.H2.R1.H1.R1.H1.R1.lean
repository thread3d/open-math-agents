import OMAReductions.R_OeisA103151_conjecture_R1_H2_R1_H1_R1
import Mathlib

open OeisA103151

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA103151_conjecture_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n ≤ 120 → n % 3 = 2 → ¬ (n - 1).Prime → n % 2 = 0 → n = 5 → a n ≥ 1
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≤ 120 → n % 3 = 2 → ¬ (n - 1).Prime → n % 2 = 0 → n ≠ 5 → a n ≥ 1
theorem main : H1 → H2 → OMA.R_OeisA103151_conjecture_R1_H2_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : n = 5
  · exact hA n h1 h2 h3 h4 h5 h
  · exact hB n h1 h2 h3 h4 h5 h
end OMA.R_OeisA103151_conjecture_R1_H2_R1_H1_R1_H1_R1
