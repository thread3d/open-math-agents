import OMAReductions.R_oeis_a237253_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a237253_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 80 < n → n = 81 → 0 < OMA.S_oeis_a237253.a n
def H2 : Prop := ∀ n : ℕ, 80 < n → n ≠ 81 → 0 < OMA.S_oeis_a237253.a n
theorem main : H1 → H2 → OMA.R_oeis_a237253_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 81
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a237253_R1_H2_R1
