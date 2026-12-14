import OMAReductions.R_oeis_a093493_R1
import Mathlib

open OMA.S_oeis_a093493
open OMA.S_oeis_a093493 OMA.TotalDivisorSymmetry

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093493_R1_H1_R1

def H1 : Prop := ∀ j : ℕ, 3 < j → 0 < a (j+1) → j = 4 → 0 < a j
def H2 : Prop := ∀ j : ℕ, 3 < j → 0 < a (j+1) → j ≠ 4 → 0 < a j
theorem main : H1 → H2 → OMA.R_oeis_a093493_R1.H1 := by
  intro hA hB j
  intro h1
  intro h2
  by_cases h : j = 4
  · exact hA j h1 h2 h
  · exact hB j h1 h2 h
end OMA.R_oeis_a093493_R1_H1_R1
