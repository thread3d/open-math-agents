import OMAReductions.R_oeis_a367711_R1_H2_R2_H2_R1
import Mathlib

open OMA.S_oeis_a367711

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a367711_R1_H2_R2_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n < 60 → ¬ (a n).Prime → a n ≤ n → n = 1 → (n = 9 ∧ a n = 9) ∨ (n = 10 ∧ a n = 8) ∨ (n = 59 ∧ a n = 49)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n < 60 → ¬ (a n).Prime → a n ≤ n → n ≠ 1 → (n = 9 ∧ a n = 9) ∨ (n = 10 ∧ a n = 8) ∨ (n = 59 ∧ a n = 49)
theorem main : H1 → H2 → OMA.R_oeis_a367711_R1_H2_R2_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a367711_R1_H2_R2_H2_R1_H1_R1
