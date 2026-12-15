import OMAReductions.R_oeis_a235140_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a235140_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → ¬ Squarefree (2 * n + 1) → n = 1 → ((2 * (n : ℚ) + 1) * bernoulli (2 * n) + 1).num % (2 * (n : ℤ) + 1) ≠ 0
def H2 : Prop := ∀ n : ℕ, 0 < n → ¬ Squarefree (2 * n + 1) → n ≠ 1 → ((2 * (n : ℚ) + 1) * bernoulli (2 * n) + 1).num % (2 * (n : ℤ) + 1) ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a235140_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a235140_R1_H1_R1
