import OMAReductions.R_oeis_a256224_R1
import Mathlib

open OMA.S_oeis_a256224

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a256224_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 100 < m → m = 101 → ∃ n : ℕ, 1 ≤ n ∧ a n = m
def H2 : Prop := ∀ m : ℕ, 100 < m → m ≠ 101 → ∃ n : ℕ, 1 ≤ n ∧ a n = m
theorem main : H1 → H2 → OMA.R_oeis_a256224_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 101
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a256224_R1_H2_R1
