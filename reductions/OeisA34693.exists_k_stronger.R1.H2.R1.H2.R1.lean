import OMAReductions.R_OeisA34693_exists_k_stronger_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA34693_exists_k_stronger_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 100000 < m → m ≤ 200000 → m = 100001 → ∃ j : ℕ, j ^ 4 < (2 * m) ^ 3 ∧ (2 * m * (j + 1) + 1).Prime
def H2 : Prop := ∀ m : ℕ, Odd m → 100000 < m → m ≤ 200000 → m ≠ 100001 → ∃ j : ℕ, j ^ 4 < (2 * m) ^ 3 ∧ (2 * m * (j + 1) + 1).Prime
theorem main : H1 → H2 → OMA.R_OeisA34693_exists_k_stronger_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 100001
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_OeisA34693_exists_k_stronger_R1_H2_R1_H2_R1
