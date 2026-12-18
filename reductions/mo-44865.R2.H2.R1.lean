import OMAReductions.R_mo_44865_R2
import Mathlib

open OMA.S_mo_44865 (d p IsFullyComposite IsLargelyComposite)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_44865_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → ¬ n.Prime → n = 4 → (IsFullyComposite n ↔ IsLargelyComposite n)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → ¬ n.Prime → n ≠ 4 → (IsFullyComposite n ↔ IsLargelyComposite n)
theorem main : H1 → H2 → OMA.R_mo_44865_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_mo_44865_R2_H2_R1
