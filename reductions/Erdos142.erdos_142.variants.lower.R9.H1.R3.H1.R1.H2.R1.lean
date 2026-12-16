import OMAReductions.R_Erdos142_erdos_142_variants_lower_R9_H1_R3_H1_R1
import Mathlib

open Erdos142

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R9_H1_R3_H1_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → ∀ J : ℕ, ∃ A : Finset ℕ, (A : Set ℕ).IsAPOfLengthFree k ∧ ∑ j ∈ Finset.range J, (r k (2 ^ j) : ℝ) / (2 : ℝ) ^ j ≤ 6 * ∑ n ∈ A, (1 : ℝ) / n
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → ∀ J : ℕ, ∃ A : Finset ℕ, (A : Set ℕ).IsAPOfLengthFree k ∧ ∑ j ∈ Finset.range J, (r k (2 ^ j) : ℝ) / (2 : ℝ) ^ j ≤ 6 * ∑ n ∈ A, (1 : ℝ) / n
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R9_H1_R3_H1_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos142_erdos_142_variants_lower_R9_H1_R3_H1_R1_H2_R1
