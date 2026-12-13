import OMAReductions.R_oeis_a290472_R2
import Mathlib

open OMA.S_oeis_a290472

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a290472_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 286 < n → n = 287 → 0 < a n
def H2 : Prop := ∀ n : ℕ, 286 < n → n ≠ 287 → 0 < a n
theorem main : H1 → H2 → OMA.R_oeis_a290472_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 287
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a290472_R2_H1_R1
