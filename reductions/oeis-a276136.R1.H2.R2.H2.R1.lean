import OMAReductions.R_oeis_a276136_R1_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a276136_R1_H2_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 30 ≤ k → ( k % 4 = 3 ∨ k % 4 = 1 ∨ k % 3 = 2 ∨ k % 10 = 0 ∨ k % 10 = 5 ∨ k % 12 = 6 ∨ k % 12 = 0 ∨ k % 18 = 3 ∨ k % 18 = 12 ∨ k % 11 = 1 ∨ k % 28 = 21 ∨ k % 28 = 7 ∨ k % 36 = 8 ∨ k % 36 = 26 ∨ k % 23 = 2 ∨ k % 52 = 33 ∨ k % 52 = 7 ∨ k % 58 = 6 ∨ k % 58 = 35 ∨ k % 60 = 52 ∨ k % 60 = 22) → k = 30 → ¬ ((4 * (3 * 2 ^ k) - 1).Prime ∧ (4 * (3 * 2 ^ k) + 1).Prime)
def H2 : Prop := ∀ k : ℕ, 30 ≤ k → ( k % 4 = 3 ∨ k % 4 = 1 ∨ k % 3 = 2 ∨ k % 10 = 0 ∨ k % 10 = 5 ∨ k % 12 = 6 ∨ k % 12 = 0 ∨ k % 18 = 3 ∨ k % 18 = 12 ∨ k % 11 = 1 ∨ k % 28 = 21 ∨ k % 28 = 7 ∨ k % 36 = 8 ∨ k % 36 = 26 ∨ k % 23 = 2 ∨ k % 52 = 33 ∨ k % 52 = 7 ∨ k % 58 = 6 ∨ k % 58 = 35 ∨ k % 60 = 52 ∨ k % 60 = 22) → k ≠ 30 → ¬ ((4 * (3 * 2 ^ k) - 1).Prime ∧ (4 * (3 * 2 ^ k) + 1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a276136_R1_H2_R2.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 30
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a276136_R1_H2_R2_H2_R1
