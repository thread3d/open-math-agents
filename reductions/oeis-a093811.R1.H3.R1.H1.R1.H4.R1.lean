import OMAReductions.R_oeis_a093811_R1_H3_R1_H1_R1
import Mathlib

open OMA.S_oeis_a093811

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093811_R1_H3_R1_H1_R1_H4_R1

def H1 : Prop := ∀ k : ℕ, 13 ≤ k → k ≤ 17 → k = 13 → recordAt (10^k-2)
def H2 : Prop := ∀ k : ℕ, 13 ≤ k → k ≤ 17 → k ≠ 13 → recordAt (10^k-2)
theorem main : H1 → H2 → OMA.R_oeis_a093811_R1_H3_R1_H1_R1.H4 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 13
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a093811_R1_H3_R1_H1_R1_H4_R1
