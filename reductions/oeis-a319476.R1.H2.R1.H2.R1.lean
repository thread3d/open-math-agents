import OMAReductions.R_oeis_a319476_R1_H2_R1
import Mathlib

open OMA.S_oeis_a319476

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a319476_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → b (n - 1) - 1 ≤ a (n ^ 2)
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → b (n - 1) - 1 ≤ a (n ^ 2)
theorem main : H1 → H2 → OMA.R_oeis_a319476_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a319476_R1_H2_R1_H2_R1
