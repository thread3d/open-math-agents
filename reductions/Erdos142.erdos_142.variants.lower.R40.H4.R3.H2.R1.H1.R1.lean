import OMAReductions.R_Erdos142_erdos_142_variants_lower_R40_H4_R3_H2_R1
import Mathlib

open Erdos142 Filter OMA.R_Erdos142_erdos_142_variants_lower_R40

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R40_H4_R3_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 6 ≤ k → k = 6 → ∃ b : ℝ, 0 < b ∧ ∀ᶠ j : ℕ in atTop, (r k (4 ^ j) : ℝ) ≤ (4 : ℝ) ^ j / Real.exp ((j : ℝ) ^ b)
def H2 : Prop := ∀ k : ℕ, 6 ≤ k → k ≠ 6 → ∃ b : ℝ, 0 < b ∧ ∀ᶠ j : ℕ in atTop, (r k (4 ^ j) : ℝ) ≤ (4 : ℝ) ^ j / Real.exp ((j : ℝ) ^ b)
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R40_H4_R3_H2_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 6
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos142_erdos_142_variants_lower_R40_H4_R3_H2_R1_H1_R1
