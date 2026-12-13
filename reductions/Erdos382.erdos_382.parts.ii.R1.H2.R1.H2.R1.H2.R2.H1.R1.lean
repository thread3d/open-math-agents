import OMAReductions.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1_H2_R2
import Mathlib

open Finset Filter
open Filter Real

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1_H2_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 21 ≤ k → k = 21 → ∀ᶠ y : ℕ in atTop, 0 < ((Icc (y^2/2+2) (y^2)).filter fun n => ∀ j ∈ Icc 1 k, (n^2+j).maxPrimeFac ≤ y).card
def H2 : Prop := ∀ k : ℕ, 21 ≤ k → k ≠ 21 → ∀ᶠ y : ℕ in atTop, 0 < ((Icc (y^2/2+2) (y^2)).filter fun n => ∀ j ∈ Icc 1 k, (n^2+j).maxPrimeFac ≤ y).card
theorem main : H1 → H2 → OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1_H2_R2.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 21
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1_H2_R2_H1_R1
