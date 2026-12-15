import OMAReductions.R_OeisA55487_conjecture_R1_H1_R1
import Mathlib

open OeisA55487

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA55487_conjecture_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → n ≤ 240 → n = 101 → ∃ x y : ℕ, n.factorial = x*y ∧ (x+1).Prime ∧ (y+1).Prime ∧ (x+y+1)^3 ≤ n.factorial^2
def H2 : Prop := ∀ n : ℕ, 100 < n → n ≤ 240 → n ≠ 101 → ∃ x y : ℕ, n.factorial = x*y ∧ (x+1).Prime ∧ (y+1).Prime ∧ (x+y+1)^3 ≤ n.factorial^2
theorem main : H1 → H2 → OMA.R_OeisA55487_conjecture_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 101
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA55487_conjecture_R1_H1_R1_H1_R1
