import OMAReductions.R_oeis_a393029_R1_H2_R1_H2_R1
import Mathlib

open OMA.S_oeis_a393029

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a393029_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 234655 < m → m = 234656 → ∃ L : List (ℕ × ℕ), Rep m L ∧ ∀ a ∈ L, 3 ≤ a.2
def H2 : Prop := ∀ m : ℕ, 234655 < m → m ≠ 234656 → ∃ L : List (ℕ × ℕ), Rep m L ∧ ∀ a ∈ L, 3 ≤ a.2
theorem main : H1 → H2 → OMA.R_oeis_a393029_R1_H2_R1_H2_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 234656
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a393029_R1_H2_R1_H2_R1_H1_R1
