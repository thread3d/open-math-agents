import OMAReductions.R_oeis_a247278_R1
import Mathlib

open OMA.S_oeis_a247278

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a247278_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000 < n → n = 3001 → ∃ k m : ℕ, 1 ≤ k ∧ k * n = nthPrime k + m ^ 2
def H2 : Prop := ∀ n : ℕ, 3000 < n → n ≠ 3001 → ∃ k m : ℕ, 1 ≤ k ∧ k * n = nthPrime k + m ^ 2
theorem main : H1 → H2 → OMA.R_oeis_a247278_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a247278_R1_H2_R1
