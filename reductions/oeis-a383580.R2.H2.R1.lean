import OMAReductions.R_oeis_a383580_R2
import Mathlib

open OMA.S_oeis_a383580
open OMA.S_oeis_a383580 SignedWeights

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a383580_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 < n → n = 4 → (P n (n/2 : ℕ)).toNat+1 ∉ S n
def H2 : Prop := ∀ n : ℕ, 3 < n → n ≠ 4 → (P n (n/2 : ℕ)).toNat+1 ∉ S n
theorem main : H1 → H2 → OMA.R_oeis_a383580_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a383580_R2_H2_R1
