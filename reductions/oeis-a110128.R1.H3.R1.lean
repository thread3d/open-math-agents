import OMAReductions.R_oeis_a110128_R1
import Mathlib

open OMA.S_oeis_a110128

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a110128_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 9 → n = 1 → (∑ j ∈ Finset.range 25, coefficient j n * (a (n + j) : ℤ)) = 0
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 9 → n ≠ 1 → (∑ j ∈ Finset.range 25, coefficient j n * (a (n + j) : ℤ)) = 0
theorem main : H1 → H2 → OMA.R_oeis_a110128_R1.H3 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a110128_R1_H3_R1
