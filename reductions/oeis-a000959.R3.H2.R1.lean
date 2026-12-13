import OMAReductions.R_oeis_a000959_R3
import Mathlib

open OMA.S_oeis_a000959

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000959_R3_H2_R1

def H1 : Prop := ∀ k : ℕ, 20 < k → k = 21 → gilbreath (b 2) k 0 = 1
def H2 : Prop := ∀ k : ℕ, 20 < k → k ≠ 21 → gilbreath (b 2) k 0 = 1
theorem main : H1 → H2 → OMA.R_oeis_a000959_R3.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 21
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a000959_R3_H2_R1
