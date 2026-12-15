import OMAReductions.R_oeis_a279144_R1_H2_R2_H2_R1_H2_R1
import Mathlib

open OMA.S_oeis_a279144

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279144_R1_H2_R2_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ t : ℕ, 13 ≤ t → t = 13 → cell 137 (t + 6) 6 1 = cell 137 t 6 1 ∧ cell 137 (t + 6) 8 1 = cell 137 t 8 1 ∧ cell 137 (t + 6) 7 2 = cell 137 t 7 2
def H2 : Prop := ∀ t : ℕ, 13 ≤ t → t ≠ 13 → cell 137 (t + 6) 6 1 = cell 137 t 6 1 ∧ cell 137 (t + 6) 8 1 = cell 137 t 8 1 ∧ cell 137 (t + 6) 7 2 = cell 137 t 7 2
theorem main : H1 → H2 → OMA.R_oeis_a279144_R1_H2_R2_H2_R1_H2_R1.H2 := by
  intro hA hB t
  intro h1
  by_cases h : t = 13
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a279144_R1_H2_R2_H2_R1_H2_R1_H2_R1
