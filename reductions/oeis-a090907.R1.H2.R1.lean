import OMAReductions.R_oeis_a090907_R1
import Mathlib

open OMA.S_oeis_a090907

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a090907_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1001 → ∃ p : ℕ, p.Prime ∧ n < p ∧ 5 * p < 6 * n
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1001 → ∃ p : ℕ, p.Prime ∧ n < p ∧ 5 * p < 6 * n
theorem main : H1 → H2 → OMA.R_oeis_a090907_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a090907_R1_H2_R1
