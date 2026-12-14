import OMAReductions.R_oeis_a000009_R3
import Mathlib

open OMA.S_oeis_a000009

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000009_R3_H2_R1

def H1 : Prop := ∀ n : ℕ, 7 < n → n = 8 → ¬ strictPartitionCount n ∣ partitionCount n
def H2 : Prop := ∀ n : ℕ, 7 < n → n ≠ 8 → ¬ strictPartitionCount n ∣ partitionCount n
theorem main : H1 → H2 → OMA.R_oeis_a000009_R3.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 8
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a000009_R3_H2_R1
