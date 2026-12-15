import OMAReductions.R_oeis_a361826_R1
import Mathlib

open Real

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a361826_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → ({x : ℝ | 0 ≤ x ∧ (n : ℝ) * Real.cos x = Real.sqrt x} ∩ Set.Icc 0 (π / 2)).ncard = 1
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → ({x : ℝ | 0 ≤ x ∧ (n : ℝ) * Real.cos x = Real.sqrt x} ∩ Set.Icc 0 (π / 2)).ncard = 1
theorem main : H1 → H2 → OMA.R_oeis_a361826_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a361826_R1_H3_R1
