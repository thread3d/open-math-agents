import OMAReductions.R_oeis_a387760_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a387760_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 8 ≤ k → k % 4 = 0 → k = 8 → ¬ ((64 * 3 ^ k - 1).Prime ∧ (64 * 3 ^ k + 1).Prime)
def H2 : Prop := ∀ k : ℕ, 8 ≤ k → k % 4 = 0 → k ≠ 8 → ¬ ((64 * 3 ^ k - 1).Prime ∧ (64 * 3 ^ k + 1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a387760_R2.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 8
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a387760_R2_H1_R1
