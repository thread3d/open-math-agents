import OMAReductions.R_oeis_a230022_R1
import Mathlib

open OMA.S_oeis_a230022

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a230022_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 1 < r → r ≠ 5 → r = 2 → a (r ^ 2 + 1) ≠ r
def H2 : Prop := ∀ r : ℕ, 1 < r → r ≠ 5 → r ≠ 2 → a (r ^ 2 + 1) ≠ r
theorem main : H1 → H2 → OMA.R_oeis_a230022_R1.H2 := by
  intro hA hB r
  intro h1
  intro h2
  by_cases h : r = 2
  · exact hA r h1 h2 h
  · exact hB r h1 h2 h
end OMA.R_oeis_a230022_R1_H2_R1
