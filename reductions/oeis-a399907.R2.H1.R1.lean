import OMAReductions.R_oeis_a399907_R2
import Mathlib

open OMA.S_oeis_a399907 Finset Filter
open scoped BigOperators Classical
open OMA.S_oeis_a399907 ParallelA399907

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a399907_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 13≤n → n = 13 → 1<row n 0 ∧ ∀ k : ℕ,row n k≠row n 0-1
def H2 : Prop := ∀ n : ℕ, 13≤n → n ≠ 13 → 1<row n 0 ∧ ∀ k : ℕ,row n k≠row n 0-1
theorem main : H1 → H2 → OMA.R_oeis_a399907_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 13
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a399907_R2_H1_R1
