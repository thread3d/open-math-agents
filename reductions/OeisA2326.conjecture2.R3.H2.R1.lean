import OMAReductions.R_OeisA2326_conjecture2_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA2326_conjecture2_R3_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 3 < p → p = 5 → (∑ j ∈ Finset.Icc 1 ((p - 1) / 2), (j : ZMod (p^2))⁻¹) ≠ 0
def H2 : Prop := ∀ p : ℕ, p.Prime → 3 < p → p ≠ 5 → (∑ j ∈ Finset.Icc 1 ((p - 1) / 2), (j : ZMod (p^2))⁻¹) ≠ 0
theorem main : H1 → H2 → OMA.R_OeisA2326_conjecture2_R3.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_OeisA2326_conjecture2_R3_H2_R1
