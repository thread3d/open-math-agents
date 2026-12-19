import OMAReductions.R_oeis_a387060_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a387060_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3 < k → (k % 60 = 3 ∨ k % 60 = 15 ∨ k % 60 = 51) → k = 15 → ¬ (Nat.Prime (16 * 3 ^ k + 1) ∧ Nat.Prime (16 * 3 ^ k - 1))
def H2 : Prop := ∀ k : ℕ, 3 < k → (k % 60 = 3 ∨ k % 60 = 15 ∨ k % 60 = 51) → k ≠ 15 → ¬ (Nat.Prime (16 * 3 ^ k + 1) ∧ Nat.Prime (16 * 3 ^ k - 1))
theorem main : H1 → H2 → OMA.R_oeis_a387060_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 15
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a387060_R1_H1_R1
