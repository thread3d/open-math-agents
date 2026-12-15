import OMAReductions.R_oeis_a137051_R1_H3_R1
import Mathlib

open OMA.S_oeis_a137051

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a137051_R1_H3_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 10000≤r → (Nat.digits 10 (r^2)).toFinset = {1,4,5} → r = 10000 → (Nat.digits 10 (r^4)).toFinset ≠ {1,4,5,8,9}
def H2 : Prop := ∀ r : ℕ, 10000≤r → (Nat.digits 10 (r^2)).toFinset = {1,4,5} → r ≠ 10000 → (Nat.digits 10 (r^4)).toFinset ≠ {1,4,5,8,9}
theorem main : H1 → H2 → OMA.R_oeis_a137051_R1_H3_R1.H2 := by
  intro hA hB r
  intro h1
  intro h2
  by_cases h : r = 10000
  · exact hA r h1 h2 h
  · exact hB r h1 h2 h
end OMA.R_oeis_a137051_R1_H3_R1_H2_R1
