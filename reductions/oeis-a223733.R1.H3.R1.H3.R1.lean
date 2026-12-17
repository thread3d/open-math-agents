import OMAReductions.R_oeis_a223733_R1_H3_R1
import Mathlib

open OMA.S_oeis_a223733

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a223733_R1_H3_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 4000 < n → n % 4 = 2 → n = 4002 → ¬ IsTerm n
def H2 : Prop := ∀ n : ℕ, 4000 < n → n % 4 = 2 → n ≠ 4002 → ¬ IsTerm n
theorem main : H1 → H2 → OMA.R_oeis_a223733_R1_H3_R1.H3 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4002
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a223733_R1_H3_R1_H3_R1
