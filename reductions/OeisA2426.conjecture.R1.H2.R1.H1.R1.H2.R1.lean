import OMAReductions.R_OeisA2426_conjecture_R1_H2_R1_H1_R1
import Mathlib

open OeisA2426 Polynomial Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA2426_conjecture_R1_H2_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p = 5 → ¬ a p ≡ 1 [MOD p ^ 4]
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≠ 5 → ¬ a p ≡ 1 [MOD p ^ 4]
theorem main : H1 → H2 → OMA.R_OeisA2426_conjecture_R1_H2_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_OeisA2426_conjecture_R1_H2_R1_H1_R1_H2_R1
