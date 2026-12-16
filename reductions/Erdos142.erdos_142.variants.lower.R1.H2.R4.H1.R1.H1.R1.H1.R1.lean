import OMAReductions.R_Erdos142_erdos_142_variants_lower_R1_H2_R4_H1_R1_H1_R1
import Mathlib

open Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R4_H1_R1_H1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, 0 < p → p = 1 → ∀ E U : Finset (ZMod p), ∃ t : ZMod p, ((U.filter (fun x => x + t ∉ E)).card : ℝ) ≤ (U.card : ℝ) * (1 - (E.card : ℝ) / p)
def H2 : Prop := ∀ p : ℕ, 0 < p → p ≠ 1 → ∀ E U : Finset (ZMod p), ∃ t : ZMod p, ((U.filter (fun x => x + t ∉ E)).card : ℝ) ≤ (U.card : ℝ) * (1 - (E.card : ℝ) / p)
theorem main : H1 → H2 → OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R4_H1_R1_H1_R1.H1 := by
  intro hA hB p
  intro h1
  by_cases h : p = 1
  · exact hA p h1 h
  · exact hB p h1 h
end OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R4_H1_R1_H1_R1_H1_R1
