import OMAReductions.R_oeis_a003679_R3
import Mathlib

open OMA.S_oeis_a003679

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a003679_R3_H3_R1

def H1 : Prop := ∀ n : ℕ, 33066 < n → ¬ (3^7 ∣ 24*n+3) → n = 33067 → n ∉ NotSum3
def H2 : Prop := ∀ n : ℕ, 33066 < n → ¬ (3^7 ∣ 24*n+3) → n ≠ 33067 → n ∉ NotSum3
theorem main : H1 → H2 → OMA.R_oeis_a003679_R3.H3 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 33067
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a003679_R3_H3_R1
