import OMAReductions.R_oeis_a320447_R1
import Mathlib

open OMA.S_oeis_a320447

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a320447_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 210 < n → n = 211 → n ∉ a320447Set
def H2 : Prop := ∀ n : ℕ, 210 < n → n ≠ 211 → n ∉ a320447Set
theorem main : H1 → H2 → OMA.R_oeis_a320447_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 211
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a320447_R1_H2_R1
