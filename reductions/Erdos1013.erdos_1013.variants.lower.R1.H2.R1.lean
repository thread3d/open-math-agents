import OMAReductions.R_Erdos1013_erdos_1013_variants_lower_R1
import Mathlib

open Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1013_erdos_1013_variants_lower_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → ∃ n : ℕ, ∃ G : SimpleGraph (Fin n), G.CliqueFree 3 ∧ G.chromaticNumber = k
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → ∃ n : ℕ, ∃ G : SimpleGraph (Fin n), G.CliqueFree 3 ∧ G.chromaticNumber = k
theorem main : H1 → H2 → OMA.R_Erdos1013_erdos_1013_variants_lower_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos1013_erdos_1013_variants_lower_R1_H2_R1
