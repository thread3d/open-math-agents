import OMAReductions.R_oeis_a098472_R1
import Mathlib

open OMA.S_oeis_a098472

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a098472_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → ¬ Nat.Prime (mersennePrime 14 * 2 ^ k - 1)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → ¬ Nat.Prime (mersennePrime 14 * 2 ^ k - 1)
theorem main : H1 → H2 → OMA.R_oeis_a098472_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a098472_R1_H2_R1
