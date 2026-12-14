import OMAReductions.R_mo_106746_R1
import Mathlib

open OMA.S_mo_106746

/-! Split at the least admissible value. -/

namespace OMA.R_mo_106746_R1_H4_R1

def H1 : Prop := ∀ s : ℕ, 2 ≤ s → s = 2 → orientableGenus (⊤ : SimpleGraph (Fin s)) ≤ completeGenus s
def H2 : Prop := ∀ s : ℕ, 2 ≤ s → s ≠ 2 → orientableGenus (⊤ : SimpleGraph (Fin s)) ≤ completeGenus s
theorem main : H1 → H2 → OMA.R_mo_106746_R1.H4 := by
  intro hA hB s
  intro h1
  by_cases h : s = 2
  · exact hA s h1 h
  · exact hB s h1 h
end OMA.R_mo_106746_R1_H4_R1
