import OMAReductions.R_oeis_a279144_R1_H2_R3_H1_R1
import Mathlib

open OMA.S_oeis_a279144

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279144_R1_H2_R3_H1_R1_H2_R1

def H1 : Prop := ∀ t : ℕ, 12 ≤ t → t = 12 → ∀ i j : Fin 11, cell 137 (t + 6) ((i.val : ℤ) - 5) ((j.val : ℤ) - 5) = cell 137 t ((i.val : ℤ) - 5) ((j.val : ℤ) - 5)
def H2 : Prop := ∀ t : ℕ, 12 ≤ t → t ≠ 12 → ∀ i j : Fin 11, cell 137 (t + 6) ((i.val : ℤ) - 5) ((j.val : ℤ) - 5) = cell 137 t ((i.val : ℤ) - 5) ((j.val : ℤ) - 5)
theorem main : H1 → H2 → OMA.R_oeis_a279144_R1_H2_R3_H1_R1.H2 := by
  intro hA hB t
  intro h1
  by_cases h : t = 12
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a279144_R1_H2_R3_H1_R1_H2_R1
