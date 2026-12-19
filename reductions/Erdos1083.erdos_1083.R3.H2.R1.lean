import OMAReductions.R_Erdos1083_erdos_1083_R3
import Mathlib

open Filter
open scoped EuclideanGeometry

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1083_erdos_1083_R3_H2_R1

def H1 : Prop := ∀ d : ℕ, 3 ≤ d → d = 3 → ∀ j : ℕ, ∃ N : ℕ, ∀ n ≥ N, 1 ≤ minimalDistinctDistances (ℝ^d) n ∧ minimalDistinctDistances (ℝ^d) n ^ (d * (j + 1)) ≤ n ^ (2 * (j + 1) + d) ∧ n ^ (2 * (j + 1)) ≤ minimalDistinctDistances (ℝ^d) n ^ (d * (j + 1)) * n ^ d
def H2 : Prop := ∀ d : ℕ, 3 ≤ d → d ≠ 3 → ∀ j : ℕ, ∃ N : ℕ, ∀ n ≥ N, 1 ≤ minimalDistinctDistances (ℝ^d) n ∧ minimalDistinctDistances (ℝ^d) n ^ (d * (j + 1)) ≤ n ^ (2 * (j + 1) + d) ∧ n ^ (2 * (j + 1)) ≤ minimalDistinctDistances (ℝ^d) n ^ (d * (j + 1)) * n ^ d
theorem main : H1 → H2 → OMA.R_Erdos1083_erdos_1083_R3.H2 := by
  intro hA hB d
  intro h1
  by_cases h : d = 3
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_Erdos1083_erdos_1083_R3_H2_R1
