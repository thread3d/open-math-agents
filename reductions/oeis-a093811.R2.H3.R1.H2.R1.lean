import OMAReductions.R_oeis_a093811_R2_H3_R1
import Mathlib

open OMA.S_oeis_a093811 OMA.R_oeis_a093811_R2

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093811_R2_H3_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 6 ≤ k → k = 6 → recordAt (10 ^ k - 2)
def H2 : Prop := ∀ k : ℕ, 6 ≤ k → k ≠ 6 → recordAt (10 ^ k - 2)
theorem main : H1 → H2 → OMA.R_oeis_a093811_R2_H3_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 6
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a093811_R2_H3_R1_H2_R1
