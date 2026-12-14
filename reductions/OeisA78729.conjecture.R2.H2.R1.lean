import OMAReductions.R_OeisA78729_conjecture_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA78729_conjecture_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 50 < m → m = 51 → ∃ x : ℕ, m < x ∧ (1 + ∏ j ∈ Finset.range m, (x * (x + 1) - j * (j + 1))).Prime
def H2 : Prop := ∀ m : ℕ, 50 < m → m ≠ 51 → ∃ x : ℕ, m < x ∧ (1 + ∏ j ∈ Finset.range m, (x * (x + 1) - j * (j + 1))).Prime
theorem main : H1 → H2 → OMA.R_OeisA78729_conjecture_R2.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 51
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_OeisA78729_conjecture_R2_H2_R1
