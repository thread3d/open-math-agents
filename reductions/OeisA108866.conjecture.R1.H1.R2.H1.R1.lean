import OMAReductions.R_OeisA108866_conjecture_R1_H1_R2
import Mathlib

open Finset Polynomial
open Finset
open Finset OeisA108866
open scoped Padic
open OeisA108866 Finset
open OeisA108866 A108866Cubic

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA108866_conjecture_R1_H1_R2_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 17 < p → 3 ≤ padicValRat p (ratExpression (p^2)) → p = 18 → ¬ (ratExpression (p^2)).num ≡ 0 [ZMOD ((p^2)^2 : ℤ)]
def H2 : Prop := ∀ p : ℕ, p.Prime → 17 < p → 3 ≤ padicValRat p (ratExpression (p^2)) → p ≠ 18 → ¬ (ratExpression (p^2)).num ≡ 0 [ZMOD ((p^2)^2 : ℤ)]
theorem main : H1 → H2 → OMA.R_OeisA108866_conjecture_R1_H1_R2.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 18
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_OeisA108866_conjecture_R1_H1_R2_H1_R1
