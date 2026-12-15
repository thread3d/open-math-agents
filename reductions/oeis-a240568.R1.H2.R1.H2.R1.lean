import OMAReductions.R_oeis_a240568_R1_H2_R1
import Mathlib

open OMA.S_oeis_a240568

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a240568_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n < 32768 → n = 2 → (n : ℝ) * (Real.log n + Real.log (Real.log n) - 1) ≤ prime n
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n < 32768 → n ≠ 2 → (n : ℝ) * (Real.log n + Real.log (Real.log n) - 1) ≤ prime n
theorem main : H1 → H2 → OMA.R_oeis_a240568_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a240568_R1_H2_R1_H2_R1
