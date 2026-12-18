import OMAReductions.R_oeis_a279144_R1_H2_R3_H3_R1_H1_R1
import Mathlib

open OMA.S_oeis_a279144

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279144_R1_H2_R3_H3_R1_H1_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 12 ≤ t → t ≤ 17 → t % 6 = 2 → t = 14 → (cell 137 t 10 0 || cell 137 t 9 1) = true
def H2 : Prop := ∀ t : ℕ, 12 ≤ t → t ≤ 17 → t % 6 = 2 → t ≠ 14 → (cell 137 t 10 0 || cell 137 t 9 1) = true
theorem main : H1 → H2 → OMA.R_oeis_a279144_R1_H2_R3_H3_R1_H1_R1.H1 := by
  intro hA hB t
  intro h1
  intro h2
  intro h3
  by_cases h : t = 14
  · exact hA t h1 h2 h3 h
  · exact hB t h1 h2 h3 h
end OMA.R_oeis_a279144_R1_H2_R3_H3_R1_H1_R1_H1_R1
