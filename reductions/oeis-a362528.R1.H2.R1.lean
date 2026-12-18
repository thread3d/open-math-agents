import OMAReductions.R_oeis_a362528_R1
import Mathlib

open OMA.S_oeis_a362528

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a362528_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 500 < k → k = 501 → {xy : ℕ × ℕ | lucas xy.1 + xy.2 ^ 2 = k}.ncard ≤ 3
def H2 : Prop := ∀ k : ℕ, 500 < k → k ≠ 501 → {xy : ℕ × ℕ | lucas xy.1 + xy.2 ^ 2 = k}.ncard ≤ 3
theorem main : H1 → H2 → OMA.R_oeis_a362528_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 501
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a362528_R1_H2_R1
