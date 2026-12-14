import OMAReductions.R_oeis_a246780_R3
import Mathlib

open OMA.S_oeis_a246780
open Real

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a246780_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, 31 ≤ n → n < 33609 → n = 31 → b (n+1) ≤ b n+1
def H2 : Prop := ∀ n : ℕ, 31 ≤ n → n < 33609 → n ≠ 31 → b (n+1) ≤ b n+1
theorem main : H1 → H2 → OMA.R_oeis_a246780_R3.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 31
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a246780_R3_H1_R1
