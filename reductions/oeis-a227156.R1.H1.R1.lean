import OMAReductions.R_oeis_a227156_R1
import Mathlib

open OMA.S_oeis_a227156

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a227156_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → ((∃ x k : ℕ, 2 ≤ k ∧ x ^ 2 + s k / 2 = n) ↔ n ≠ 23)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → ((∃ x k : ℕ, 2 ≤ k ∧ x ^ 2 + s k / 2 = n) ↔ n ≠ 23)
theorem main : H1 → H2 → OMA.R_oeis_a227156_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a227156_R1_H1_R1
