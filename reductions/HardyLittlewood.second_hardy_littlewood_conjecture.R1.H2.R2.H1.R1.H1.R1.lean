import OMAReductions.R_HardyLittlewood_second_hardy_littlewood_conjecture_R1_H2_R2_H1_R1
import Mathlib

open scoped Nat.Prime

/-! Split at the least admissible value. -/

namespace OMA.R_HardyLittlewood_second_hardy_littlewood_conjecture_R1_H2_R2_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 347 ≤ n → n = 347 → (n : ℝ) / Real.log (n : ℝ) * (1 + 9 / (10 * Real.log (n : ℝ))) ≤ (π n : ℝ)
def H2 : Prop := ∀ n : ℕ, 347 ≤ n → n ≠ 347 → (n : ℝ) / Real.log (n : ℝ) * (1 + 9 / (10 * Real.log (n : ℝ))) ≤ (π n : ℝ)
theorem main : H1 → H2 → OMA.R_HardyLittlewood_second_hardy_littlewood_conjecture_R1_H2_R2_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 347
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_HardyLittlewood_second_hardy_littlewood_conjecture_R1_H2_R2_H1_R1_H1_R1
