import OMAReductions.R_Erdos142_erdos_142_variants_lower_R13_H3_R1_H2_R1
import Mathlib

open Erdos142 Filter
open OMA.R_Erdos142_erdos_142_variants_lower_R13

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R13_H3_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 4 ≤ k → 2 ≤ k % 5 → k = 4 → ∀ᶠ j : ℕ in atTop, j ^ 2 * r k (4 ^ j) ≤ 4 ^ j
def H2 : Prop := ∀ k : ℕ, 4 ≤ k → 2 ≤ k % 5 → k ≠ 4 → ∀ᶠ j : ℕ in atTop, j ^ 2 * r k (4 ^ j) ≤ 4 ^ j
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R13_H3_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 4
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos142_erdos_142_variants_lower_R13_H3_R1_H2_R1_H1_R1
