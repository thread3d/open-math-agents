import OMAReductions.R_oeis_a109799_R1
import Mathlib

open OMA.S_oeis_a109799

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a109799_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 3 ≤ p → p = 3 → (IsChenPrime (2 ^ p - 1) ↔ (2 ^ p - 1).Prime ∧ ((2 ^ p + 1) / 3).Prime)
def H2 : Prop := ∀ p : ℕ, p.Prime → 3 ≤ p → p ≠ 3 → (IsChenPrime (2 ^ p - 1) ↔ (2 ^ p - 1).Prime ∧ ((2 ^ p + 1) / 3).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a109799_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a109799_R1_H1_R1
