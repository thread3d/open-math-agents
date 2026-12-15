import OMAReductions.R_mo_512244_R1
import Mathlib

open Function OMA.S_mo_512244

/-! Split at the least admissible value. -/

namespace OMA.R_mo_512244_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p = 3 → (∀ a b : ZMod p, hasCycleType (quadraticMap a b) ↔ ¬ IsSquare a ∧ ¬ IsSquare b ∧ orderOf (a * b) = (p - 1) / 2)
def H2 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p ≠ 3 → (∀ a b : ZMod p, hasCycleType (quadraticMap a b) ↔ ¬ IsSquare a ∧ ¬ IsSquare b ∧ orderOf (a * b) = (p - 1) / 2)
theorem main : H1 → H2 → OMA.R_mo_512244_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_mo_512244_R1_H1_R1
