import OMAReductions.R_mo_332255_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mo_332255_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 < p → p ≤ 15000 → p = 6 → ∃ q m : ℕ, q.Prime ∧ q < p ∧ m ^ 2 < p ∧ q * m ^ 2 ≡ 1 [MOD p]
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 < p → p ≤ 15000 → p ≠ 6 → ∃ q m : ℕ, q.Prime ∧ q < p ∧ m ^ 2 < p ∧ q * m ^ 2 ≡ 1 [MOD p]
theorem main : H1 → H2 → OMA.R_mo_332255_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 6
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_mo_332255_R1_H1_R1
