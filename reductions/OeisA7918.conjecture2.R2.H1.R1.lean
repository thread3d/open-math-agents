import OMAReductions.R_OeisA7918_conjecture2_R2
import Mathlib

open OeisA7918

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA7918_conjecture2_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 6 ≤ k → k = 6 → (Nat.nth Nat.Prime (k + 1) : ℝ) < (Nat.nth Nat.Prime k : ℝ) ^ (1 + 1 / ((k : ℝ) + 1))
def H2 : Prop := ∀ k : ℕ, 6 ≤ k → k ≠ 6 → (Nat.nth Nat.Prime (k + 1) : ℝ) < (Nat.nth Nat.Prime k : ℝ) ^ (1 + 1 / ((k : ℝ) + 1))
theorem main : H1 → H2 → OMA.R_OeisA7918_conjecture2_R2.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 6
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_OeisA7918_conjecture2_R2_H1_R1
