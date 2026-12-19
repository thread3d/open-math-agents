import OMAReductions.R_mse_3897185_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_3897185_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → (n % 3 = 2 → 3 ∣ (n - 1) ^ n + n) ∧ (Nat.Prime (n + 1) → n + 1 ∣ (n - 1) ^ n + n)
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → (n % 3 = 2 → 3 ∣ (n - 1) ^ n + n) ∧ (Nat.Prime (n + 1) → n + 1 ∣ (n - 1) ^ n + n)
theorem main : H1 → H2 → OMA.R_mse_3897185_R3.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mse_3897185_R3_H1_R1
