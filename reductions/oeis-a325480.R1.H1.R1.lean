import OMAReductions.R_oeis_a325480_R1
import Mathlib

open OMA.S_oeis_a325480

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a325480_R1_H1_R1

def H1 : Prop := ∀ i : ℕ, 6 ≤ i → i < terms.length → i = 6 → terms.getD i 0 ∈ S (i + 3)
def H2 : Prop := ∀ i : ℕ, 6 ≤ i → i < terms.length → i ≠ 6 → terms.getD i 0 ∈ S (i + 3)
theorem main : H1 → H2 → OMA.R_oeis_a325480_R1.H1 := by
  intro hA hB i
  intro h1
  intro h2
  by_cases h : i = 6
  · exact hA i h1 h2 h
  · exact hB i h1 h2 h
end OMA.R_oeis_a325480_R1_H1_R1
