import OMAReductions.R_oeis_a286302_R1
import Mathlib

open OMA.S_oeis_a286302

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a286302_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 12000 < n → n = 12001 → 2 ≤ a133364 n
def H2 : Prop := ∀ n : ℕ, 12000 < n → n ≠ 12001 → 2 ≤ a133364 n
theorem main : H1 → H2 → OMA.R_oeis_a286302_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 12001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a286302_R1_H2_R1
