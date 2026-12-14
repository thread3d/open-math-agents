import OMAReductions.R_oeis_a374916_R1
import Mathlib

open OMA.S_oeis_a374916
open OMA.S_oeis_a374916 PrimorialTriples

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a374916_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 0<x → x%30∈residues → x = 1 → ∃ j : ℕ, 2≤j ∧ a j = rad x
def H2 : Prop := ∀ x : ℕ, 0<x → x%30∈residues → x ≠ 1 → ∃ j : ℕ, 2≤j ∧ a j = rad x
theorem main : H1 → H2 → OMA.R_oeis_a374916_R1.H1 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 1
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_oeis_a374916_R1_H1_R1
