import OMAReductions.R_oeis_a342100_R2
import Mathlib

open OMA.S_oeis_a342100

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a342100_R2_H4_R1

def H1 : Prop := ∀ n : ℕ, 1000000000000 < n → n = 1000000000001 → rho n ≤ rho 7254
def H2 : Prop := ∀ n : ℕ, 1000000000000 < n → n ≠ 1000000000001 → rho n ≤ rho 7254
theorem main : H1 → H2 → OMA.R_oeis_a342100_R2.H4 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1000000000001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a342100_R2_H4_R1
