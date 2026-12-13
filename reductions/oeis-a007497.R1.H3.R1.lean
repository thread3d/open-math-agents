import OMAReductions.R_oeis_a007497_R1
import Mathlib

open OMA.S_oeis_a007497

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a007497_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 34 < n → n = 35 → 9 ∣ a n
def H2 : Prop := ∀ n : ℕ, 34 < n → n ≠ 35 → 9 ∣ a n
theorem main : H1 → H2 → OMA.R_oeis_a007497_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 35
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a007497_R1_H3_R1
