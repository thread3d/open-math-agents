import OMAReductions.R_oeis_a138220_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a138220_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 10 < m → m = 11 → ∃ k : ℕ, 0 < k ∧ ((30 * k) ^ (2 ^ m) + 1).Prime
def H2 : Prop := ∀ m : ℕ, 10 < m → m ≠ 11 → ∃ k : ℕ, 0 < k ∧ ((30 * k) ^ (2 ^ m) + 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a138220_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 11
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a138220_R1_H2_R1
