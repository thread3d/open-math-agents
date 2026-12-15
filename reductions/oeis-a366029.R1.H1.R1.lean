import OMAReductions.R_oeis_a366029_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a366029_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 < k → ((2 ^ k - 1).Prime ∨ ∃ m : ℕ, k = 2 ^ (2 ^ m) + 1) → k = 2 → (2 ^ k - 1) * k ^ 2 ∣ (k - 1) ^ (2 ^ k - 2) - 1
def H2 : Prop := ∀ k : ℕ, 1 < k → ((2 ^ k - 1).Prime ∨ ∃ m : ℕ, k = 2 ^ (2 ^ m) + 1) → k ≠ 2 → (2 ^ k - 1) * k ^ 2 ∣ (k - 1) ^ (2 ^ k - 2) - 1
theorem main : H1 → H2 → OMA.R_oeis_a366029_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 2
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a366029_R1_H1_R1
