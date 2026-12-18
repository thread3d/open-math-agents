import OMAReductions.R_oeis_a279144_R1_H2_R2_H1_R2_H1_R1
import Mathlib

open OMA.S_oeis_a279144
open OMA.R_oeis_a279144_R1_H2_R2 (local_rules)
open OMA.R_oeis_a279144_R1_H2_R2_H1_R2 (even_update)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279144_R1_H2_R2_H1_R2_H1_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 12 ≤ t → t % 2 = 1 → t = 13 → (cell 137 t 7 3 || cell 137 t 5 3 || cell 137 t 6 4) = true
def H2 : Prop := ∀ t : ℕ, 12 ≤ t → t % 2 = 1 → t ≠ 13 → (cell 137 t 7 3 || cell 137 t 5 3 || cell 137 t 6 4) = true
theorem main : H1 → H2 → OMA.R_oeis_a279144_R1_H2_R2_H1_R2_H1_R1.H1 := by
  intro hA hB t
  intro h1
  intro h2
  by_cases h : t = 13
  · exact hA t h1 h2 h
  · exact hB t h1 h2 h
end OMA.R_oeis_a279144_R1_H2_R2_H1_R2_H1_R1_H1_R1
