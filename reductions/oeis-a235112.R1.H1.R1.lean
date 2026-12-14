import OMAReductions.R_oeis_a235112_R1
import Mathlib

open Finset OMA.S_oeis_a235112
open OMA.S_oeis_a235112
open OMA.S_oeis_a235112 A235112Reroot
open OMA.S_oeis_a235112 A235112 A235112Reroot A235112PrimeRatio

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a235112_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 6 ≤ n → n = 6 → (n : ℝ) * Real.log n < (prime n : ℝ)
def H2 : Prop := ∀ n : ℕ, 6 ≤ n → n ≠ 6 → (n : ℝ) * Real.log n < (prime n : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a235112_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 6
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a235112_R1_H1_R1
