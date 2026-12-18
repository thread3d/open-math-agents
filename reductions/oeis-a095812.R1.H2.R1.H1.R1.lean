import OMAReductions.R_oeis_a095812_R1_H2_R1
import Mathlib

open scoped BigOperators
open OMA.S_oeis_a095812
open OMA.S_oeis_a095812 OMA.A095812Packed

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a095812_R1_H2_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 1734517 < m → m % 8 = 3 → 0 < r m → m = 1734523 → 34 < r m
def H2 : Prop := ∀ m : ℕ, 1734517 < m → m % 8 = 3 → 0 < r m → m ≠ 1734523 → 34 < r m
theorem main : H1 → H2 → OMA.R_oeis_a095812_R1_H2_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 1734523
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_oeis_a095812_R1_H2_R1_H1_R1
