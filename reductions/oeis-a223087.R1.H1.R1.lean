import OMAReductions.R_oeis_a223087_R1
import Mathlib

open OMA.S_oeis_a223087

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a223087_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, n ≤ 300 → 2 ≤ n → n = 300 → a n ≠ a 1
def H2 : Prop := ∀ n : ℕ, n ≤ 300 → 2 ≤ n → n ≠ 300 → a n ≠ a 1
theorem main : H1 → H2 → OMA.R_oeis_a223087_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 300
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a223087_R1_H1_R1
