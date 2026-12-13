import OMAReductions.R_OeisA210186_conjecture_1_R2
import Mathlib

open Finset UniqueFactorizationMonoid OeisA210186

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA210186_conjecture_1_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → ¬ (8 ∣ a n)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → ¬ (8 ∣ a n)
theorem main : H1 → H2 → OMA.R_OeisA210186_conjecture_1_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA210186_conjecture_1_R2_H1_R1
