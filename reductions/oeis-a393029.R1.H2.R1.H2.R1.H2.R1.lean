import OMAReductions.R_oeis_a393029_R1_H2_R1_H2_R1
import Mathlib

open OMA.S_oeis_a393029

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a393029_R1_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3199 < n → n ≤ 238880 → n = 3200 → ways n ≠ 2
def H2 : Prop := ∀ n : ℕ, 3199 < n → n ≤ 238880 → n ≠ 3200 → ways n ≠ 2
theorem main : H1 → H2 → OMA.R_oeis_a393029_R1_H2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 3200
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a393029_R1_H2_R1_H2_R1_H2_R1
