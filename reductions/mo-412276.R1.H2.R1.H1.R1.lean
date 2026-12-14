import OMAReductions.R_mo_412276_R1_H2_R1
import Mathlib

open OMA.S_mo_412276 Function

/-! Split at the least admissible value. -/

namespace OMA.R_mo_412276_R1_H2_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 60 < x → x ≤ 80 → x = 61 → ∃ j : ℕ, OMA.S_mo_412276.T^[j] (3 ^ x) = 1
def H2 : Prop := ∀ x : ℕ, 60 < x → x ≤ 80 → x ≠ 61 → ∃ j : ℕ, OMA.S_mo_412276.T^[j] (3 ^ x) = 1
theorem main : H1 → H2 → OMA.R_mo_412276_R1_H2_R1.H1 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 61
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_mo_412276_R1_H2_R1_H1_R1
