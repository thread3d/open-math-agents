import OMAReductions.R_OeisA7406_conjecture_R2_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA7406_conjecture_R2_H1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 2047 < p → p = 2048 → ¬ p ^ 3 ∣ OeisA7406.a (p - 1)
def H2 : Prop := ∀ p : ℕ, p.Prime → 2047 < p → p ≠ 2048 → ¬ p ^ 3 ∣ OeisA7406.a (p - 1)
theorem main : H1 → H2 → OMA.R_OeisA7406_conjecture_R2_H1_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 2048
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_OeisA7406_conjecture_R2_H1_R1_H1_R1
