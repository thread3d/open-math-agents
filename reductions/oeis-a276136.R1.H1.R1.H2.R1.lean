import OMAReductions.R_oeis_a276136_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a276136_R1_H1_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 30 ≤ k → (k % 4 = 0 ∨ k % 4 = 3 ∨ k % 10 = 1 ∨ k % 10 = 0 ∨ k % 12 = 7 ∨ k % 12 = 6 ∨ k % 18 = 4 ∨ k % 18 = 3 ∨ k % 11 = 2 ∨ k % 11 = 1) → k = 30 → ¬ ((4 * (3 * 2 ^ k) - 1).Prime ∧ (2 * (3 * 2 ^ k) - 1).Prime)
def H2 : Prop := ∀ k : ℕ, 30 ≤ k → (k % 4 = 0 ∨ k % 4 = 3 ∨ k % 10 = 1 ∨ k % 10 = 0 ∨ k % 12 = 7 ∨ k % 12 = 6 ∨ k % 18 = 4 ∨ k % 18 = 3 ∨ k % 11 = 2 ∨ k % 11 = 1) → k ≠ 30 → ¬ ((4 * (3 * 2 ^ k) - 1).Prime ∧ (2 * (3 * 2 ^ k) - 1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a276136_R1_H1_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 30
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a276136_R1_H1_R1_H2_R1
