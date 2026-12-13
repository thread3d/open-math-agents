import OMAReductions.R_oeis_a035026_R2
import Mathlib

open OMA.S_oeis_a035026

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a035026_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 496 < n → n = 497 → 30 < a n
def H2 : Prop := ∀ n : ℕ, 496 < n → n ≠ 497 → 30 < a n
theorem main : H1 → H2 → OMA.R_oeis_a035026_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 497
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a035026_R2_H2_R1
