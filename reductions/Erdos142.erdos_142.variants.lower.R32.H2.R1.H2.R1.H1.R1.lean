import OMAReductions.R_Erdos142_erdos_142_variants_lower_R32_H2_R1_H2_R1
import Mathlib

open Erdos142 Filter Real

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R32_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → ¬ 5 ∣ k → k = 3 → ∀ j L : ℕ, ∃ N : ℕ, L ≤ N ∧ 2 ^ (3 * j) * r k N ≤ N
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → ¬ 5 ∣ k → k ≠ 3 → ∀ j L : ℕ, ∃ N : ℕ, L ≤ N ∧ 2 ^ (3 * j) * r k N ≤ N
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R32_H2_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 3
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos142_erdos_142_variants_lower_R32_H2_R1_H2_R1_H1_R1
