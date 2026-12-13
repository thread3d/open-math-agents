import OMAReductions.R_oeis_a246646_R1
import Mathlib

open OMA.S_oeis_a246646

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a246646_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 0 < x → x = 1 → ∃ j, orbit x j = 1
def H2 : Prop := ∀ x : ℕ, 0 < x → x ≠ 1 → ∃ j, orbit x j = 1
theorem main : H1 → H2 → OMA.R_oeis_a246646_R1.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 1
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_oeis_a246646_R1_H1_R1
