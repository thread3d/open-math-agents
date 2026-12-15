import OMAReductions.R_mo_331984_R2
import Mathlib

open Classical

/-! Split at the least admissible value. -/

namespace OMA.R_mo_331984_R2_H2_R1

def H1 : Prop := ∀ idx : ℕ, 16384 ≤ idx → idx = 16384 → ∃ q p : ℕ, q.Prime ∧ p.Prime ∧ 3 ≤ q ∧ q < p ∧ q + p = 8 + 2 * idx
def H2 : Prop := ∀ idx : ℕ, 16384 ≤ idx → idx ≠ 16384 → ∃ q p : ℕ, q.Prime ∧ p.Prime ∧ 3 ≤ q ∧ q < p ∧ q + p = 8 + 2 * idx
theorem main : H1 → H2 → OMA.R_mo_331984_R2.H2 := by
  intro hA hB idx
  intro h1
  by_cases h : idx = 16384
  · exact hA idx h1 h
  · exact hB idx h1 h
end OMA.R_mo_331984_R2_H2_R1
