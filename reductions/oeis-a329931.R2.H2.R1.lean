import OMAReductions.R_oeis_a329931_R2
import Mathlib

open OMA.S_oeis_a329931

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a329931_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n < 14 → n = 4 → a n < P n
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n < 14 → n ≠ 4 → a n < P n
theorem main : H1 → H2 → OMA.R_oeis_a329931_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 4
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a329931_R2_H2_R1
