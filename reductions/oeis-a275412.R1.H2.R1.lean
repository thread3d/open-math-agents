import OMAReductions.R_oeis_a275412_R1
import Mathlib

open OMA.S_oeis_a275412

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a275412_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → b n = 0 → n = 1 → a n = 0
def H2 : Prop := ∀ n : ℕ, 0 < n → b n = 0 → n ≠ 1 → a n = 0
theorem main : H1 → H2 → OMA.R_oeis_a275412_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a275412_R1_H2_R1
