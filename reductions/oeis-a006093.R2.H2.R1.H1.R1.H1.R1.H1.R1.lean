import OMAReductions.R_oeis_a006093_R2_H2_R1_H1_R1_H1_R1
import Mathlib

open scoped BigOperators
open Finset OMA.S_oeis_a006093

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a006093_R2_H2_R1_H1_R1_H1_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 3 ≤ t → t = 3 → (1 / 9 : ℚ) ≠ intervalSum 1 2 2 t
def H2 : Prop := ∀ t : ℕ, 3 ≤ t → t ≠ 3 → (1 / 9 : ℚ) ≠ intervalSum 1 2 2 t
theorem main : H1 → H2 → OMA.R_oeis_a006093_R2_H2_R1_H1_R1_H1_R1.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 3
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a006093_R2_H2_R1_H1_R1_H1_R1_H1_R1
