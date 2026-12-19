import OMAReductions.R_oeis_a396456_R1_H1_R1
import Mathlib

open OMA.S_oeis_a396456
open PrimeCompleteMersenne

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a396456_R1_H1_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → primorial 127 ∣ m → m = 1 → 2*(2^m-1) < primorial m
def H2 : Prop := ∀ m : ℕ, 0 < m → primorial 127 ∣ m → m ≠ 1 → 2*(2^m-1) < primorial m
theorem main : H1 → H2 → OMA.R_oeis_a396456_R1_H1_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a396456_R1_H1_R1_H2_R1
