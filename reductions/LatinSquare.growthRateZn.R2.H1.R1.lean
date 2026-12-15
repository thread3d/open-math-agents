import OMAReductions.R_LatinSquare_growthRateZn_R2
import Mathlib

open Finset Filter Real LatinSquare
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_LatinSquare_growthRateZn_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → ∀ L : LatinSquare n, (numTransversals L : ℝ) ≤ ∏ j ∈ range n, (1 + (↑(j*(j-1)) : ℝ)/((n:ℝ)-2))
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → ∀ L : LatinSquare n, (numTransversals L : ℝ) ≤ ∏ j ∈ range n, (1 + (↑(j*(j-1)) : ℝ)/((n:ℝ)-2))
theorem main : H1 → H2 → OMA.R_LatinSquare_growthRateZn_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_LatinSquare_growthRateZn_R2_H1_R1
