import OMAReductions.R_oeis_a087713_R2_H1_R1
import Mathlib

open OMA.S_oeis_a087713
open OMA.R_oeis_a087713_R2

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a087713_R2_H1_R1_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 5 ≤ q → (2 * q - 1).Prime → q = 5 → termAtPrime (2 * q - 1) = q
def H2 : Prop := ∀ q : ℕ, q.Prime → 5 ≤ q → (2 * q - 1).Prime → q ≠ 5 → termAtPrime (2 * q - 1) = q
theorem main : H1 → H2 → OMA.R_oeis_a087713_R2_H1_R1.H1 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  by_cases h : q = 5
  · exact hA q h1 h2 h3 h
  · exact hB q h1 h2 h3 h
end OMA.R_oeis_a087713_R2_H1_R1_H1_R1
