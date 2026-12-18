import OMAReductions.R_oeis_a047873_R1
import Mathlib

open OMA.S_oeis_a047873

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a047873_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → lb n = (t (t n - t (n / 3)) + (n - n / 3 - 1)) / (n - n / 3)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → lb n = (t (t n - t (n / 3)) + (n - n / 3 - 1)) / (n - n / 3)
theorem main : H1 → H2 → OMA.R_oeis_a047873_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a047873_R1_H1_R1
