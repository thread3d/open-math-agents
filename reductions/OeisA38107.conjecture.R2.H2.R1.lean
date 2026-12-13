import OMAReductions.R_OeisA38107_conjecture_R2
import Mathlib

open OeisA38107
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA38107_conjecture_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → m = 2 → ∃ p : ℕ, p.Prime ∧ m^2 ≤ p ∧ p < (m+1)^2
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → m ≠ 2 → ∃ p : ℕ, p.Prime ∧ m^2 ≤ p ∧ p < (m+1)^2
theorem main : H1 → H2 → OMA.R_OeisA38107_conjecture_R2.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 2
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_OeisA38107_conjecture_R2_H2_R1
