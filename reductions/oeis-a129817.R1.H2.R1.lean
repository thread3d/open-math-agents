import OMAReductions.R_oeis_a129817_R1
import Mathlib

open Filter
open OMA.S_oeis_a129817

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a129817_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → r n < r (n + 1) ∧ s (n + 1) < s n
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → r n < r (n + 1) ∧ s (n + 1) < s n
theorem main : H1 → H2 → OMA.R_oeis_a129817_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a129817_R1_H2_R1
