import OMAReductions.R_oeis_a054978_R1_H1_R1
import Mathlib

open OMA.S_oeis_a054978

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a054978_R1_H1_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 6 ≤ m → m = 6 → ∀ j ≤ 3 * 2 ^ m, gilbreathRow (2 ^ m) j ≤ 4
def H2 : Prop := ∀ m : ℕ, 6 ≤ m → m ≠ 6 → ∀ j ≤ 3 * 2 ^ m, gilbreathRow (2 ^ m) j ≤ 4
theorem main : H1 → H2 → OMA.R_oeis_a054978_R1_H1_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 6
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a054978_R1_H1_R1_H1_R1
