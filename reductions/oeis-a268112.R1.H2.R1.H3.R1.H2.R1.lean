import OMAReductions.R_oeis_a268112_R1_H2_R1_H3_R1
import Mathlib

open Finset OMA.S_oeis_a268112

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a268112_R1_H2_R1_H3_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 3511 < p → 2^(p-1) ≡ 1 [MOD p^3] → p = 3512 → 48*((2:ZMod (p^5))^(p-1)-1) ≠ 7*(p:ZMod (p^5))^3*(∑ i ∈ Icc 1 ((p-1)/2), ((i:ZMod (p^5))⁻¹)^3)
def H2 : Prop := ∀ p : ℕ, p.Prime → 3511 < p → 2^(p-1) ≡ 1 [MOD p^3] → p ≠ 3512 → 48*((2:ZMod (p^5))^(p-1)-1) ≠ 7*(p:ZMod (p^5))^3*(∑ i ∈ Icc 1 ((p-1)/2), ((i:ZMod (p^5))⁻¹)^3)
theorem main : H1 → H2 → OMA.R_oeis_a268112_R1_H2_R1_H3_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 3512
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a268112_R1_H2_R1_H3_R1_H2_R1
