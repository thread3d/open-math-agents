import OMAReductions.R_oeis_a192820_R1
import Mathlib

open Nat Filter OMA.S_oeis_a192820
open scoped Classical
open Nat OMA.S_oeis_a192820

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a192820_R1_H2_R1

def H1 : Prop := ∀ x : ℕ, 470 ≤ x → x = 470 → primeCounting x ≤ 2 * primeCounting (x/2)
def H2 : Prop := ∀ x : ℕ, 470 ≤ x → x ≠ 470 → primeCounting x ≤ 2 * primeCounting (x/2)
theorem main : H1 → H2 → OMA.R_oeis_a192820_R1.H2 := by
  intro hA hB x
  intro h1
  by_cases h : x = 470
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_oeis_a192820_R1_H2_R1
