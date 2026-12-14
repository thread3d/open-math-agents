import OMAReductions.R_mse_2410720_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_2410720_R1_H2_R1_H4_R1

def H1 : Prop := ∀ m : ℕ, 2450 < m → m = 2451 → ∃ e : ℕ, 0 < e ∧ e < m ∧ (m ^ 2 + e ^ 2).Prime
def H2 : Prop := ∀ m : ℕ, 2450 < m → m ≠ 2451 → ∃ e : ℕ, 0 < e ∧ e < m ∧ (m ^ 2 + e ^ 2).Prime
theorem main : H1 → H2 → OMA.R_mse_2410720_R1_H2_R1.H4 := by
  intro hA hB m
  intro h1
  by_cases h : m = 2451
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_mse_2410720_R1_H2_R1_H4_R1
