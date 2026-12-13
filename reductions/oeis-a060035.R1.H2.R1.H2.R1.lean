import OMAReductions.R_oeis_a060035_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a060035_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 148 < n → n = 149 → 2 ∈ Nat.digits 3 (2 ^ n)
def H2 : Prop := ∀ n : ℕ, 148 < n → n ≠ 149 → 2 ∈ Nat.digits 3 (2 ^ n)
theorem main : H1 → H2 → OMA.R_oeis_a060035_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 149
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a060035_R1_H2_R1_H2_R1
