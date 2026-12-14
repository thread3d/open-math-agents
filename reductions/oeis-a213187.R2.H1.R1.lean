import OMAReductions.R_oeis_a213187_R2
import Mathlib

open OMA.S_oeis_a213187

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a213187_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → p n ≠ 0
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → p n ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a213187_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a213187_R2_H1_R1
