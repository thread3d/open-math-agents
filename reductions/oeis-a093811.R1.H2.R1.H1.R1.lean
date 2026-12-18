import OMAReductions.R_oeis_a093811_R1_H2_R1
import Mathlib

open Finset OMA.S_oeis_a093811

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093811_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 2<k → k<3*(23+10^27*24) → k = 3 → recordAt (10^k-4)
def H2 : Prop := ∀ k : ℕ, 2<k → k<3*(23+10^27*24) → k ≠ 3 → recordAt (10^k-4)
theorem main : H1 → H2 → OMA.R_oeis_a093811_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 3
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a093811_R1_H2_R1_H1_R1
