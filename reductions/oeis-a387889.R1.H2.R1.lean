import OMAReductions.R_oeis_a387889_R1
import Mathlib

open OMA.S_oeis_a387889

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a387889_R1_H2_R1

def H1 : Prop := ∀ s : ℕ, 25 < s → s = 26 → ¬ GapAt s 2
def H2 : Prop := ∀ s : ℕ, 25 < s → s ≠ 26 → ¬ GapAt s 2
theorem main : H1 → H2 → OMA.R_oeis_a387889_R1.H2 := by
  intro hA hB s
  intro h1
  by_cases h : s = 26
  · exact hA s h1 h
  · exact hB s h1 h
end OMA.R_oeis_a387889_R1_H2_R1
