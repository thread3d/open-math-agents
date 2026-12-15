import OMAReductions.R_wp_erdos_oler_conjecture_R1
import Mathlib

open OMA.S_wp_erdos_oler_conjecture

/-! Split at the least admissible value. -/

namespace OMA.R_wp_erdos_oler_conjecture_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → k = 2 → optSide (k * (k + 1) / 2) = 2 * ((k : ℝ) - 1) + 2 * Real.sqrt 3
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → k ≠ 2 → optSide (k * (k + 1) / 2) = 2 * ((k : ℝ) - 1) + 2 * Real.sqrt 3
theorem main : H1 → H2 → OMA.R_wp_erdos_oler_conjecture_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 2
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_wp_erdos_oler_conjecture_R1_H1_R1
