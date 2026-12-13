import OMAReductions.R_oeis_a068192_R1_H1_R1
import Mathlib

open OMA.S_oeis_a068192

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a068192_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 500 ≤ n → n < 1000 → n = 500 → (aSeq n).Prime
def H2 : Prop := ∀ n : ℕ, 500 ≤ n → n < 1000 → n ≠ 500 → (aSeq n).Prime
theorem main : H1 → H2 → OMA.R_oeis_a068192_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 500
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a068192_R1_H1_R1_H2_R1
