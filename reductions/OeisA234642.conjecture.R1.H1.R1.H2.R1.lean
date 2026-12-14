import OMAReductions.R_OeisA234642_conjecture_R1_H1_R1
import Mathlib

open OeisA234642

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA234642_conjecture_R1_H1_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 1 < m → ¬ IsPrimePow m → m = 2 → ∃ u : ℕ, Odd u ∧ ModTotientEq m u
def H2 : Prop := ∀ m : ℕ, Odd m → 1 < m → ¬ IsPrimePow m → m ≠ 2 → ∃ u : ℕ, Odd u ∧ ModTotientEq m u
theorem main : H1 → H2 → OMA.R_OeisA234642_conjecture_R1_H1_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 2
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_OeisA234642_conjecture_R1_H1_R1_H2_R1
