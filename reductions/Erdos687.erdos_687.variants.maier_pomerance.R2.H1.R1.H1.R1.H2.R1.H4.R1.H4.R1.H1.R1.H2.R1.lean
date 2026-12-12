import OMAReductions.R_Erdos687_erdos_687_variants_maier_pomerance_R2_H1_R1_H1_R1_H2_R1_H4_R1_H4_R1_H1_R1
import Mathlib

open Filter Finset Real
open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos687_erdos_687_variants_maier_pomerance_R2_H1_R1_H1_R1_H2_R1_H4_R1_H4_R1_H1_R1_H2_R1

def H1 : Prop := ∀ (m : ℕ) (S : Finset ℕ), 3 ≤ m → (∀ t ∈ S, t.Prime ∧ 3 ≤ t ∧ t < m) → m = 1 → 1 / (9 * (Real.log m) ^ 2) ≤ ∏ t ∈ S, (1 - ((t : ℝ) - 1)⁻¹)
def H2 : Prop := ∀ (m : ℕ) (S : Finset ℕ), 3 ≤ m → (∀ t ∈ S, t.Prime ∧ 3 ≤ t ∧ t < m) → m ≠ 1 → 1 / (9 * (Real.log m) ^ 2) ≤ ∏ t ∈ S, (1 - ((t : ℝ) - 1)⁻¹)
theorem main : H1 → H2 → OMA.R_Erdos687_erdos_687_variants_maier_pomerance_R2_H1_R1_H1_R1_H2_R1_H4_R1_H4_R1_H1_R1.H2 := by
  intro hA hB m S
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m S h1 h2 h
  · exact hB m S h1 h2 h
end OMA.R_Erdos687_erdos_687_variants_maier_pomerance_R2_H1_R1_H1_R1_H2_R1_H4_R1_H4_R1_H1_R1_H2_R1
