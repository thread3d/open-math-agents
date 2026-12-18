import OMAReductions.R_mo_374788_R2
import Mathlib

open OMA.S_mo_374788 (a)

/-! Split at the least admissible value. -/

namespace OMA.R_mo_374788_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → a ((3 ^ k - 1) / 2) = 2 * 3 ^ (k - 1)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → a ((3 ^ k - 1) / 2) = 2 * 3 ^ (k - 1)
theorem main : H1 → H2 → OMA.R_mo_374788_R2.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_mo_374788_R2_H1_R1
