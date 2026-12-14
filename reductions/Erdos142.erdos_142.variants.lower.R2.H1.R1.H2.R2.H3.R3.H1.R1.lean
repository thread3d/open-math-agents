import OMAReductions.R_Erdos142_erdos_142_variants_lower_R2_H1_R1_H2_R2_H3_R3
import Mathlib

open Erdos142 Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R2_H1_R1_H2_R2_H3_R3_H1_R1

def H1 : Prop := ∀ k : ℕ, 5 ≤ k → k = 5 → ∀ N : ℕ, r k (4 * N) ≤ 4 * r k N
def H2 : Prop := ∀ k : ℕ, 5 ≤ k → k ≠ 5 → ∀ N : ℕ, r k (4 * N) ≤ 4 * r k N
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R2_H1_R1_H2_R2_H3_R3.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 5
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos142_erdos_142_variants_lower_R2_H1_R1_H2_R2_H3_R3_H1_R1
