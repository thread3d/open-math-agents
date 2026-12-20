import OMAReductions.R_oeis_a377335_R1
import Mathlib

open Finset Set OMA.S_oeis_a377335
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a377335_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 6 ≤ n → n % 3 = 2 → n = 8 → a n < a (n - 1)
def H2 : Prop := ∀ n : ℕ, 6 ≤ n → n % 3 = 2 → n ≠ 8 → a n < a (n - 1)
theorem main : H1 → H2 → OMA.R_oeis_a377335_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 8
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a377335_R1_H1_R1
