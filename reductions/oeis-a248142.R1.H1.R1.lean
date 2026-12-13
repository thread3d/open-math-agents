import OMAReductions.R_oeis_a248142_R1
import Mathlib

open OMA.S_oeis_a248142

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a248142_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ∣ A (n - 1) + A n
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ∣ A (n - 1) + A n
theorem main : H1 → H2 → OMA.R_oeis_a248142_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a248142_R1_H1_R1
