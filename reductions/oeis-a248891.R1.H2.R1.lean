import OMAReductions.R_oeis_a248891_R1
import Mathlib

open OMA.S_oeis_a248891

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a248891_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → lesserTwin (n + 1) ≠ 0 → n = 1 → ((lesserTwin (n + 1) : ℕ) : ℝ) ^ ((1 : ℝ) / ((n : ℝ) + 1)) < ((lesserTwin n : ℕ) : ℝ) ^ ((1 : ℝ) / (n : ℝ))
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → lesserTwin (n + 1) ≠ 0 → n ≠ 1 → ((lesserTwin (n + 1) : ℕ) : ℝ) ^ ((1 : ℝ) / ((n : ℝ) + 1)) < ((lesserTwin n : ℕ) : ℝ) ^ ((1 : ℝ) / (n : ℝ))
theorem main : H1 → H2 → OMA.R_oeis_a248891_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a248891_R1_H2_R1
