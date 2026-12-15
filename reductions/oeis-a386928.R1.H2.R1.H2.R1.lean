import OMAReductions.R_oeis_a386928_R1_H2_R1
import Mathlib

open OMA.S_oeis_a386928

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a386928_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 29 ≤ n → 58 < n → n ≤ 87 → vals.getD (n - 29) 0 = 1 → n = 30 → Module.rank ℤ (E n).toAffine.Point ≤ 1
def H2 : Prop := ∀ n : ℕ, 29 ≤ n → 58 < n → n ≤ 87 → vals.getD (n - 29) 0 = 1 → n ≠ 30 → Module.rank ℤ (E n).toAffine.Point ≤ 1
theorem main : H1 → H2 → OMA.R_oeis_a386928_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 30
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a386928_R1_H2_R1_H2_R1
