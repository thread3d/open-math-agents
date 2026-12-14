import OMAReductions.R_oeis_a010048_R2
import Mathlib

open OMA.S_oeis_a010048 Polynomial Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a010048_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 1 < n → n = 3 → ¬ Irreducible (fibPoly n)
def H2 : Prop := ∀ n : ℕ, Odd n → 1 < n → n ≠ 3 → ¬ Irreducible (fibPoly n)
theorem main : H1 → H2 → OMA.R_oeis_a010048_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 3
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a010048_R2_H1_R1
