import OMAReductions.R_oeis_a141345_R1_H1_R1
import Mathlib

open OMA.S_oeis_a141345

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a141345_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, IsHighlyComposite n → 55440 < n → n = 55441 → primeDistance n = 1 ∨ (primeDistance n).Prime
def H2 : Prop := ∀ n : ℕ, IsHighlyComposite n → 55440 < n → n ≠ 55441 → primeDistance n = 1 ∨ (primeDistance n).Prime
theorem main : H1 → H2 → OMA.R_oeis_a141345_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 55441
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a141345_R1_H1_R1_H2_R1
