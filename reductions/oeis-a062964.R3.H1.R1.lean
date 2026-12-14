import OMAReductions.R_oeis_a062964_R3
import Mathlib

open OMA.S_oeis_a062964 Filter Topology

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a062964_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → |Real.pi * 16^n - 16 * (x n : ℝ)| ≤ 2
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → |Real.pi * 16^n - 16 * (x n : ℝ)| ≤ 2
theorem main : H1 → H2 → OMA.R_oeis_a062964_R3.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a062964_R3_H1_R1
