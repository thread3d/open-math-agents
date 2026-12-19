import OMAReductions.R_OeisA38098_conjecture2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA38098_conjecture2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 15646 < n → n = 15647 → (n : ℝ) ^ 2 * (1 / Real.log ((n : ℝ) ^ 2) + 1 / Real.log ((n : ℝ) ^ 2) ^ 2 + 2 / Real.log ((n : ℝ) ^ 2) ^ 3 + 6 / Real.log ((n : ℝ) ^ 2) ^ 4) ≤ (Nat.primeCounting (n ^ 2) : ℝ)
def H2 : Prop := ∀ n : ℕ, 15646 < n → n ≠ 15647 → (n : ℝ) ^ 2 * (1 / Real.log ((n : ℝ) ^ 2) + 1 / Real.log ((n : ℝ) ^ 2) ^ 2 + 2 / Real.log ((n : ℝ) ^ 2) ^ 3 + 6 / Real.log ((n : ℝ) ^ 2) ^ 4) ≤ (Nat.primeCounting (n ^ 2) : ℝ)
theorem main : H1 → H2 → OMA.R_OeisA38098_conjecture2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 15647
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA38098_conjecture2_R1_H2_R1_H1_R1
