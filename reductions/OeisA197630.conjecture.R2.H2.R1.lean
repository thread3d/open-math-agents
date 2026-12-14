import OMAReductions.R_OeisA197630_conjecture_R2
import Mathlib

open OeisA197630

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA197630_conjecture_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → 2 < lerchQuotient p
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → 2 < lerchQuotient p
theorem main : H1 → H2 → OMA.R_OeisA197630_conjecture_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_OeisA197630_conjecture_R2_H2_R1
