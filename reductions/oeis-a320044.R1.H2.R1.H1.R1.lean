import OMAReductions.R_oeis_a320044_R1_H2_R1
import Mathlib

open Finset OMA.S_oeis_a320044

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a320044_R1_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 256 ≤ p → p < 400000 → p % 12 = 11 → p = 263 → (p+1)/6 ≤ cnt 3 p
def H2 : Prop := ∀ p : ℕ, p.Prime → 256 ≤ p → p < 400000 → p % 12 = 11 → p ≠ 263 → (p+1)/6 ≤ cnt 3 p
theorem main : H1 → H2 → OMA.R_oeis_a320044_R1_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : p = 263
  · exact hA p h1 h2 h3 h4 h
  · exact hB p h1 h2 h3 h4 h
end OMA.R_oeis_a320044_R1_H2_R1_H1_R1
