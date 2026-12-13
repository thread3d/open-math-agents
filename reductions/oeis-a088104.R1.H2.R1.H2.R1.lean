import OMAReductions.R_oeis_a088104_R1_H2_R1
import Mathlib

open OMA.S_oeis_a088104

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a088104_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → pr n ≤ 100 * (n - 1) ^ 2
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → pr n ≤ 100 * (n - 1) ^ 2
theorem main : H1 → H2 → OMA.R_oeis_a088104_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a088104_R1_H2_R1_H2_R1
