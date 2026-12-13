import OMAReductions.R_oeis_a093811_R2_H2_R1_H2_R1
import Mathlib

open Finset OMA.S_oeis_a093811

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093811_R2_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ K : ℕ, 5≤K → K≤15 → K = 5 → recordAt (10^K-4)
def H2 : Prop := ∀ K : ℕ, 5≤K → K≤15 → K ≠ 5 → recordAt (10^K-4)
theorem main : H1 → H2 → OMA.R_oeis_a093811_R2_H2_R1_H2_R1.H1 := by
  intro hA hB K
  intro h1
  intro h2
  by_cases h : K = 5
  · exact hA K h1 h2 h
  · exact hB K h1 h2 h
end OMA.R_oeis_a093811_R2_H2_R1_H2_R1_H1_R1
