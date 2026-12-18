import OMAReductions.R_oeis_a370501_R1
import Mathlib

open OMA.S_oeis_a370501

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a370501_R1_H1_R1

def H1 : Prop := ∀ d : ℕ, 0 < d → d = 1 → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ Even (a n) ∧ Nat.Coprime d (sopfr (a n))
def H2 : Prop := ∀ d : ℕ, 0 < d → d ≠ 1 → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ Even (a n) ∧ Nat.Coprime d (sopfr (a n))
theorem main : H1 → H2 → OMA.R_oeis_a370501_R1.H1 := by
  intro hA hB d
  intro h1
  by_cases h : d = 1
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_oeis_a370501_R1_H1_R1
