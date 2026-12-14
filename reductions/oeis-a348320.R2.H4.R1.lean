import OMAReductions.R_oeis_a348320_R2
import Mathlib

open OMA.S_oeis_a348320

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a348320_R2_H4_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n = 2 → ¬ IsPal (n ^ 9)
def H2 : Prop := ∀ n : ℕ, 1 < n → n ≠ 2 → ¬ IsPal (n ^ 9)
theorem main : H1 → H2 → OMA.R_oeis_a348320_R2.H4 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a348320_R2_H4_R1
