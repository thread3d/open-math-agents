import OMAReductions.R_oeis_a366908_R1
import Mathlib

open OMA.S_oeis_a366908

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a366908_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → ¬ IsPrimePow m → m = 1 → ∃ n : ℕ, 1 ≤ n ∧ a n = m
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → ¬ IsPrimePow m → m ≠ 1 → ∃ n : ℕ, 1 ≤ n ∧ a n = m
theorem main : H1 → H2 → OMA.R_oeis_a366908_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a366908_R1_H2_R1
