import OMAReductions.R_oeis_a378550_R1
import Mathlib

open OMA.S_oeis_a378550
open ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a378550_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 10000 < n → n = 10001 → a n = pow2Ind n + nondefInd n
def H2 : Prop := ∀ n : ℕ, 10000 < n → n ≠ 10001 → a n = pow2Ind n + nondefInd n
theorem main : H1 → H2 → OMA.R_oeis_a378550_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 10001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a378550_R1_H2_R1
