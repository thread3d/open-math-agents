import OMAReductions.R_mo_207565_R2
import Mathlib

open OMA.S_mo_207565 (d)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_207565_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k ≤ 100 → 0 < d k → k = 1 → 0 < d (k + 1) ∨ 0 < d (k + 2) ∨ 0 < d (k + 3)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≤ 100 → 0 < d k → k ≠ 1 → 0 < d (k + 1) ∨ 0 < d (k + 2) ∨ 0 < d (k + 3)
theorem main : H1 → H2 → OMA.R_mo_207565_R2.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  by_cases h : k = 1
  · exact hA k h1 h2 h3 h
  · exact hB k h1 h2 h3 h
end OMA.R_mo_207565_R2_H1_R1
