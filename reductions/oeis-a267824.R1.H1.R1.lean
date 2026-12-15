import OMAReductions.R_oeis_a267824_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a267824_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, Nat.Prime p → 5 ≤ p → p = 5 → (2 * p ^ 2 - 1).choose (p ^ 2 - 1) ≡ (2 * p - 1).choose (p - 1) [MOD p ^ 6]
def H2 : Prop := ∀ p : ℕ, Nat.Prime p → 5 ≤ p → p ≠ 5 → (2 * p ^ 2 - 1).choose (p ^ 2 - 1) ≡ (2 * p - 1).choose (p - 1) [MOD p ^ 6]
theorem main : H1 → H2 → OMA.R_oeis_a267824_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a267824_R1_H1_R1
