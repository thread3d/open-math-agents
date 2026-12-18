import OMAReductions.R_oeis_a374334_R1
import Mathlib

open OMA.S_oeis_a374334 (r x)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a374334_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → 8 / (32*(n:ℝ)^2+28*n-3) - 21 / (256*(n:ℝ)^5) ≤ Int.fract ((16:ℝ)^n*Real.pi)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → 8 / (32*(n:ℝ)^2+28*n-3) - 21 / (256*(n:ℝ)^5) ≤ Int.fract ((16:ℝ)^n*Real.pi)
theorem main : H1 → H2 → OMA.R_oeis_a374334_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a374334_R1_H1_R1
