import OMAReductions.R_mo_499750_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_499750_R2_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 60184 ≤ n → n = 60184 → (Nat.primeCounting n : ℝ) ≤ (n : ℝ) / (Real.log (n : ℝ) - 11/10)
def H2 : Prop := ∀ n : ℕ, 60184 ≤ n → n ≠ 60184 → (Nat.primeCounting n : ℝ) ≤ (n : ℝ) / (Real.log (n : ℝ) - 11/10)
theorem main : H1 → H2 → OMA.R_mo_499750_R2_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 60184
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_499750_R2_H2_R1_H2_R1
