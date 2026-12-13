import OMAReductions.R_Erdos142_erdos_142_variants_lower_R12_H1_R3_H2_R1
import Mathlib

open Erdos142 Filter Real

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R12_H1_R3_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, Nat.Prime k → 3 ≤ k → k = 3 → ∀ᶠ N : ℕ in atTop, log (N : ℝ) ^ 4 * (r k N : ℝ) < N
def H2 : Prop := ∀ k : ℕ, Nat.Prime k → 3 ≤ k → k ≠ 3 → ∀ᶠ N : ℕ in atTop, log (N : ℝ) ^ 4 * (r k N : ℝ) < N
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R12_H1_R3_H2_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 3
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos142_erdos_142_variants_lower_R12_H1_R3_H2_R1_H2_R1
