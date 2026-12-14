import OMAReductions.R_oeis_a094087_R1
import Mathlib

open scoped BigOperators
open Finset OMA.S_oeis_a094087
open OMA.S_oeis_a094087

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a094087_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 1 ≤ r → r = 1 → a (5 * r + 1) ≤ 5 * r ^ 2 + 4 * r - 1
def H2 : Prop := ∀ r : ℕ, 1 ≤ r → r ≠ 1 → a (5 * r + 1) ≤ 5 * r ^ 2 + 4 * r - 1
theorem main : H1 → H2 → OMA.R_oeis_a094087_R1.H2 := by
  intro hA hB r
  intro h1
  by_cases h : r = 1
  · exact hA r h1 h
  · exact hB r h1 h
end OMA.R_oeis_a094087_R1_H2_R1
