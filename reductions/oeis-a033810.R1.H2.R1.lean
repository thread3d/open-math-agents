import OMAReductions.R_oeis_a033810_R1
import Mathlib

open OMA.S_oeis_a033810

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a033810_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 ≤ n → n = 1000 → 1 - pDistinct n ((Int.ceil (Real.sqrt (2 * n * Real.log 2) + (3 - 2 * Real.log 2) / 6 + (9 - 4 * Real.log 2 ^ 2) / (72 * Real.sqrt (2 * n * Real.log 2)) - 2 * Real.log 2 ^ 2 / (135 * n))).toNat - 1) < (1:ℝ)/2
def H2 : Prop := ∀ n : ℕ, 1000 ≤ n → n ≠ 1000 → 1 - pDistinct n ((Int.ceil (Real.sqrt (2 * n * Real.log 2) + (3 - 2 * Real.log 2) / 6 + (9 - 4 * Real.log 2 ^ 2) / (72 * Real.sqrt (2 * n * Real.log 2)) - 2 * Real.log 2 ^ 2 / (135 * n))).toNat - 1) < (1:ℝ)/2
theorem main : H1 → H2 → OMA.R_oeis_a033810_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1000
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a033810_R1_H2_R1
