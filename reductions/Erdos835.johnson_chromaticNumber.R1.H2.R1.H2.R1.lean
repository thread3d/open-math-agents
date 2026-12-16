import OMAReductions.R_Erdos835_johnson_chromaticNumber_R1_H2_R1
import Mathlib

open SimpleGraph
open scoped SimpleGraph
open SimpleGraph Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos835_johnson_chromaticNumber_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 12 ≤ k → (k + 1).Prime → k = 12 → ¬ (johnson (2 * k) k).Colorable (k + 1)
def H2 : Prop := ∀ k : ℕ, 12 ≤ k → (k + 1).Prime → k ≠ 12 → ¬ (johnson (2 * k) k).Colorable (k + 1)
theorem main : H1 → H2 → OMA.R_Erdos835_johnson_chromaticNumber_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 12
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos835_johnson_chromaticNumber_R1_H2_R1_H2_R1
