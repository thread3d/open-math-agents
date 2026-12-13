import OMAReductions.R_oeis_a279143_R2
import Mathlib

open OMA.S_oeis_a279143 Finset Filter PowerSeries

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279143_R2_H1_R1

def H1 : Prop := ∀ t : ℕ, 500≤t → t = 500 → |a (t+8)-256*a t| < 576
def H2 : Prop := ∀ t : ℕ, 500≤t → t ≠ 500 → |a (t+8)-256*a t| < 576
theorem main : H1 → H2 → OMA.R_oeis_a279143_R2.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 500
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a279143_R2_H1_R1
