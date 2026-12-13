import OMAReductions.R_oeis_a000959_R5
import Mathlib

open OMA.S_oeis_a000959

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a000959_R5_H1_R1

def H1 : Prop := ∀ t : ℕ, 200 ≤ t → t = 200 → gilbreath (b 2) t 1 ≤ 2
def H2 : Prop := ∀ t : ℕ, 200 ≤ t → t ≠ 200 → gilbreath (b 2) t 1 ≤ 2
theorem main : H1 → H2 → OMA.R_oeis_a000959_R5.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 200
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a000959_R5_H1_R1
