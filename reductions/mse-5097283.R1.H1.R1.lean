import OMAReductions.R_mse_5097283_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_5097283_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 5000 → n = 1 → (4 ^ n < 3 ^ (n + 1) % 2 ^ n * 2 ^ n + 3 ^ n ↔ n = 1 ∨ n = 2 ∨ n = 5 ∨ n = 10)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 5000 → n ≠ 1 → (4 ^ n < 3 ^ (n + 1) % 2 ^ n * 2 ^ n + 3 ^ n ↔ n = 1 ∨ n = 2 ∨ n = 5 ∨ n = 10)
theorem main : H1 → H2 → OMA.R_mse_5097283_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mse_5097283_R1_H1_R1
