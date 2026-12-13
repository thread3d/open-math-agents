import OMAReductions.R_oeis_a005809_R2
import Mathlib

open Finset
open scoped Nat

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a005809_R2_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p = 5 → ¬ (3*p).choose p ≡ 3 [MOD p^6]
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≠ 5 → ¬ (3*p).choose p ≡ 3 [MOD p^6]
theorem main : H1 → H2 → OMA.R_oeis_a005809_R2.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a005809_R2_H1_R1
