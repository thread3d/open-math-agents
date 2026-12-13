import OMAReductions.R_mo_91375_R1
import Mathlib

open OMA.S_mo_91375

/-! Split at the least admissible value. -/

namespace OMA.R_mo_91375_R1_H2_R1

def H1 : Prop := ∀ j : ℕ, 0 < j → j = 1 → ∀ᶠ k : ℕ in Filter.atTop, j * leastTerms k ≤ k * Nat.log 2 k
def H2 : Prop := ∀ j : ℕ, 0 < j → j ≠ 1 → ∀ᶠ k : ℕ in Filter.atTop, j * leastTerms k ≤ k * Nat.log 2 k
theorem main : H1 → H2 → OMA.R_mo_91375_R1.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_mo_91375_R1_H2_R1
