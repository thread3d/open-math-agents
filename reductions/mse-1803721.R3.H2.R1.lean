import OMAReductions.R_mse_1803721_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_1803721_R3_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → ¬ Nat.Prime n → n = 4 → ¬ (n ^ 2 ∣ 3 ^ n + 2 ^ n + 1)
def H2 : Prop := ∀ n : ℕ, 1 < n → ¬ Nat.Prime n → n ≠ 4 → ¬ (n ^ 2 ∣ 3 ^ n + 2 ^ n + 1)
theorem main : H1 → H2 → OMA.R_mse_1803721_R3.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mse_1803721_R3_H2_R1
