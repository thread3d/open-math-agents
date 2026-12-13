import OMAReductions.R_mo_467751_R1
import Mathlib

open scoped Pointwise
open OMA.S_mo_467751 (solutions)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_467751_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 5 ≤ k → k = 5 → ∃ c : ℕ, 0 < c ∧ (solutions c).ncard = k
def H2 : Prop := ∀ k : ℕ, 5 ≤ k → k ≠ 5 → ∃ c : ℕ, 0 < c ∧ (solutions c).ncard = k
theorem main : H1 → H2 → OMA.R_mo_467751_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 5
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_mo_467751_R1_H2_R1
