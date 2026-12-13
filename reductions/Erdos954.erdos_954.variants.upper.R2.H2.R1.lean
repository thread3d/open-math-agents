import OMAReductions.R_Erdos954_erdos_954_variants_upper_R2
import Mathlib

open Filter Asymptotics

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos954_erdos_954_variants_upper_R2_H2_R1

def H1 : Prop := ∀ j : ℕ, 0 < j → j = 1 → ∀ᶠ x : ℕ in atTop, j * Erdos954.solutionCount x ≤ (j + 1) * x
def H2 : Prop := ∀ j : ℕ, 0 < j → j ≠ 1 → ∀ᶠ x : ℕ in atTop, j * Erdos954.solutionCount x ≤ (j + 1) * x
theorem main : H1 → H2 → OMA.R_Erdos954_erdos_954_variants_upper_R2.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_Erdos954_erdos_954_variants_upper_R2_H2_R1
