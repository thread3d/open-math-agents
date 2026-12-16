import OMAReductions.R_opg_concavity_of_van_der_waerden_numbers_R1
import Mathlib

open OMA.S_opg_concavity_of_van_der_waerden_numbers

/-! Split at the least admissible value. -/

namespace OMA.R_opg_concavity_of_van_der_waerden_numbers_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → w (k + 1) 2 ≤ w k 3
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → w (k + 1) 2 ≤ w k 3
theorem main : H1 → H2 → OMA.R_opg_concavity_of_van_der_waerden_numbers_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_opg_concavity_of_van_der_waerden_numbers_R1_H1_R1
