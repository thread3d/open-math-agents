import OMAReductions.R_oeis_a282986_R1_H1_R1
import Mathlib

open OMA.S_oeis_a282986

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282986_R1_H1_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 104 ≤ t → t = 104 → cell 541 t 10 6 = decide (t % 2 = 0) ∧ cell 541 t 11 6 = decide (t % 2 = 1)
def H2 : Prop := ∀ t : ℕ, 104 ≤ t → t ≠ 104 → cell 541 t 10 6 = decide (t % 2 = 0) ∧ cell 541 t 11 6 = decide (t % 2 = 1)
theorem main : H1 → H2 → OMA.R_oeis_a282986_R1_H1_R1.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 104
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a282986_R1_H1_R1_H1_R1
