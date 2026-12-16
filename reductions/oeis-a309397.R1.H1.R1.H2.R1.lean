import OMAReductions.R_oeis_a309397_R1_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a309397_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 10^11 < p → p^3 ∣ OMA.S_oeis_a309397.harmonicNum (p-1) → p = 100000000001 → padicValRat p (harmonic (p-1)) = 3 ∨ padicValRat p (harmonic (p-1)) = 4
def H2 : Prop := ∀ p : ℕ, p.Prime → 10^11 < p → p^3 ∣ OMA.S_oeis_a309397.harmonicNum (p-1) → p ≠ 100000000001 → padicValRat p (harmonic (p-1)) = 3 ∨ padicValRat p (harmonic (p-1)) = 4
theorem main : H1 → H2 → OMA.R_oeis_a309397_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 100000000001
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a309397_R1_H1_R1_H2_R1
