import OMAReductions.R_OeisA108866_conjecture_R1_H1_R1
import Mathlib

open OeisA108866
open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA108866_conjecture_R1_H1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 17 < p → 3 ≤ padicValRat p (∑ i ∈ Finset.range (p-1), 1 / ((i+1 : ℕ) : ℚ)) → p = 19 → ¬ (ratExpression (p^2)).num ≡ 0 [ZMOD (((p^2 : ℕ) : ℤ)^2)]
def H2 : Prop := ∀ p : ℕ, p.Prime → 17 < p → 3 ≤ padicValRat p (∑ i ∈ Finset.range (p-1), 1 / ((i+1 : ℕ) : ℚ)) → p ≠ 19 → ¬ (ratExpression (p^2)).num ≡ 0 [ZMOD (((p^2 : ℕ) : ℤ)^2)]
theorem main : H1 → H2 → OMA.R_OeisA108866_conjecture_R1_H1_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 19
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_OeisA108866_conjecture_R1_H1_R1_H1_R1
