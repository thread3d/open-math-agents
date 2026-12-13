import OMAReductions.R_oeis_a089026_R1_H1_R1
import Mathlib

open OMA.S_oeis_a089026
open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a089026_R1_H1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 < p → p = 11 → ¬ (2*p-1).choose (p-1) ≡ 1 [MOD p^5]
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 < p → p ≠ 11 → ¬ (2*p-1).choose (p-1) ≡ 1 [MOD p^5]
theorem main : H1 → H2 → OMA.R_oeis_a089026_R1_H1_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 11
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a089026_R1_H1_R1_H1_R1
