import OMAReductions.R_oeis_a284027_R2_H2_R1
import Mathlib

open OMA.S_oeis_a284027 OMA.R_oeis_a284027_R2

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a284027_R2_H2_R1_H2_R1

def H1 : Prop := ∀ t : ℕ, 29 ≤ t → t = 29 → (cell 782 t 5 2 = true ∨ cell 782 t 4 3 = true)
def H2 : Prop := ∀ t : ℕ, 29 ≤ t → t ≠ 29 → (cell 782 t 5 2 = true ∨ cell 782 t 4 3 = true)
theorem main : H1 → H2 → OMA.R_oeis_a284027_R2_H2_R1.H2 := by
  intro hA hB t
  intro h1
  by_cases h : t = 29
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a284027_R2_H2_R1_H2_R1
