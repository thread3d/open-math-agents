import OMAReductions.R_oeis_a066450_R1
import Mathlib

open Filter Function Topology
open OMA.S_oeis_a066450

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a066450_R1_H3_R1

def H1 : Prop := ∀ b : ℕ, 2 ≤ b → b = 2 → 0 < leastStart b
def H2 : Prop := ∀ b : ℕ, 2 ≤ b → b ≠ 2 → 0 < leastStart b
theorem main : H1 → H2 → OMA.R_oeis_a066450_R1.H3 := by
  intro hA hB b
  intro h1
  by_cases h : b = 2
  · exact hA b h1 h
  · exact hB b h1 h
end OMA.R_oeis_a066450_R1_H3_R1
