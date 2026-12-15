import OMAReductions.R_OeisA64313_conjecture_R1_H2_R2
import Mathlib

open Real

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA64313_conjecture_R1_H2_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 400 < n → n = 401 → 181 / 1000 / (n : ℝ) ^ 2 ≤ Int.fract ((n : ℝ) ^ 2 / (4 * Real.pi) - Real.pi / 12)
def H2 : Prop := ∀ n : ℕ, 400 < n → n ≠ 401 → 181 / 1000 / (n : ℝ) ^ 2 ≤ Int.fract ((n : ℝ) ^ 2 / (4 * Real.pi) - Real.pi / 12)
theorem main : H1 → H2 → OMA.R_OeisA64313_conjecture_R1_H2_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 401
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA64313_conjecture_R1_H2_R2_H2_R1
