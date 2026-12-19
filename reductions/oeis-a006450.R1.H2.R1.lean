import OMAReductions.R_oeis_a006450_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a006450_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 ≤ n → n = 1000 → (Nat.nth Nat.Prime (Nat.nth Nat.Prime ((n + 1) - 1) - 1) : ℝ) ^ (1 / ((n + 1 : ℕ) : ℝ)) < (Nat.nth Nat.Prime (Nat.nth Nat.Prime (n - 1) - 1) : ℝ) ^ (1 / (n : ℝ))
def H2 : Prop := ∀ n : ℕ, 1000 ≤ n → n ≠ 1000 → (Nat.nth Nat.Prime (Nat.nth Nat.Prime ((n + 1) - 1) - 1) : ℝ) ^ (1 / ((n + 1 : ℕ) : ℝ)) < (Nat.nth Nat.Prime (Nat.nth Nat.Prime (n - 1) - 1) : ℝ) ^ (1 / (n : ℝ))
theorem main : H1 → H2 → OMA.R_oeis_a006450_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1000
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a006450_R1_H2_R1
