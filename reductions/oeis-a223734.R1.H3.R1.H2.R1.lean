import OMAReductions.R_oeis_a223734_R1_H3_R1
import Mathlib

open OMA.S_oeis_a223734

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a223734_R1_H3_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 6000 < n → n % 8 ≠ 7 → n % 4 ≠ 0 → n = 6001 → ¬ IsTerm n
def H2 : Prop := ∀ n : ℕ, 6000 < n → n % 8 ≠ 7 → n % 4 ≠ 0 → n ≠ 6001 → ¬ IsTerm n
theorem main : H1 → H2 → OMA.R_oeis_a223734_R1_H3_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 6001
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a223734_R1_H3_R1_H2_R1
