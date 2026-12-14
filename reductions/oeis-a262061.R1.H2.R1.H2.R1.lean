import OMAReductions.R_oeis_a262061_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a262061_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → (1 + 1 / (n : ℝ)) ^ n < Real.exp 1
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → (1 + 1 / (n : ℝ)) ^ n < Real.exp 1
theorem main : H1 → H2 → OMA.R_oeis_a262061_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a262061_R1_H2_R1_H2_R1
