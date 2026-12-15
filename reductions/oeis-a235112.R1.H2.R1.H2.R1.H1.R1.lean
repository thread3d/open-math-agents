import OMAReductions.R_oeis_a235112_R1_H2_R1_H2_R1
import Mathlib

open Real Nat
open OMA.S_oeis_a235112

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a235112_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Even n → 6 ≤ n → n < 6000000 → n = 6 → (OMA.S_oeis_a235112.prime n : ℝ) < (n : ℝ) * (Real.log n + Real.log (Real.log n))
def H2 : Prop := ∀ n : ℕ, Even n → 6 ≤ n → n < 6000000 → n ≠ 6 → (OMA.S_oeis_a235112.prime n : ℝ) < (n : ℝ) * (Real.log n + Real.log (Real.log n))
theorem main : H1 → H2 → OMA.R_oeis_a235112_R1_H2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 6
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a235112_R1_H2_R1_H2_R1_H1_R1
