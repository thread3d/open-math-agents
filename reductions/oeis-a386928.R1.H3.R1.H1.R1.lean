import OMAReductions.R_oeis_a386928_R1_H3_R1
import Mathlib

open OMA.S_oeis_a386928
open Polynomial WeierstrassCurve.Affine.Point

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a386928_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 29 ≤ n → n ≤ 60 → vals.getD (n-29) 0 = 2 → n = 29 → Module.rank ℤ (E n).toAffine.Point ≤ 2
def H2 : Prop := ∀ n : ℕ, 29 ≤ n → n ≤ 60 → vals.getD (n-29) 0 = 2 → n ≠ 29 → Module.rank ℤ (E n).toAffine.Point ≤ 2
theorem main : H1 → H2 → OMA.R_oeis_a386928_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 29
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a386928_R1_H3_R1_H1_R1
