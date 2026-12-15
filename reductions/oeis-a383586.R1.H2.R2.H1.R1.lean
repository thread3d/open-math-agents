import OMAReductions.R_oeis_a383586_R1_H2_R2
import Mathlib

open OMA.S_oeis_a383586

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a383586_R1_H2_R2_H1_R1

def H1 : Prop := ∀ S : ℕ, S = 1 → (39 < S → ¬ hasDiameter S 3) ∧ (86 < S → ¬ hasDiameter S 4) ∧ (472 < S → ¬ hasDiameter S 6)
def H2 : Prop := ∀ S : ℕ, S ≠ 1 → (39 < S → ¬ hasDiameter S 3) ∧ (86 < S → ¬ hasDiameter S 4) ∧ (472 < S → ¬ hasDiameter S 6)
theorem main : H1 → H2 → OMA.R_oeis_a383586_R1_H2_R2.H1 := by
  intro hA hB S

  by_cases h : S = 1
  · exact hA S  h
  · exact hB S  h
end OMA.R_oeis_a383586_R1_H2_R2_H1_R1
