import OMAReductions.R_oeis_a320044_R1
import Mathlib

open Finset
open OMA.S_oeis_a320044

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a320044_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 256 ≤ p → p % 12 = 5 → p = 257 → (p+1)/6 ≤ cnt 3 p
def H2 : Prop := ∀ p : ℕ, p.Prime → 256 ≤ p → p % 12 = 5 → p ≠ 257 → (p+1)/6 ≤ cnt 3 p
theorem main : H1 → H2 → OMA.R_oeis_a320044_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 257
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a320044_R1_H1_R1
