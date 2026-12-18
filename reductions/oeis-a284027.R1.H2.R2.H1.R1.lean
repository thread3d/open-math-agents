import OMAReductions.R_oeis_a284027_R1_H2_R2
import Mathlib

open OMA.S_oeis_a284027 OMA.R_oeis_a284027_R1

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a284027_R1_H2_R2_H1_R1

def H1 : Prop := ∀ t : ℕ, 28 ≤ t → t % 2 = 0 → t = 28 → cell 782 t 7 3 = true
def H2 : Prop := ∀ t : ℕ, 28 ≤ t → t % 2 = 0 → t ≠ 28 → cell 782 t 7 3 = true
theorem main : H1 → H2 → OMA.R_oeis_a284027_R1_H2_R2.H1 := by
  intro hA hB t
  intro h1
  intro h2
  by_cases h : t = 28
  · exact hA t h1 h2 h
  · exact hB t h1 h2 h
end OMA.R_oeis_a284027_R1_H2_R2_H1_R1
