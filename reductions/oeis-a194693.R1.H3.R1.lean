import OMAReductions.R_oeis_a194693_R1
import Mathlib

open OMA.S_oeis_a194693

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a194693_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → a (2 ^ k + 2) = 10
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → a (2 ^ k + 2) = 10
theorem main : H1 → H2 → OMA.R_oeis_a194693_R1.H3 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a194693_R1_H3_R1
