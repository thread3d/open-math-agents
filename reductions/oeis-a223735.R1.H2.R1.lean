import OMAReductions.R_oeis_a223735_R1
import Mathlib

open OMA.S_oeis_a223735

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a223735_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 130 < m → (m % 8 = 1 ∨ m % 8 = 2 ∨ m % 8 = 5) → m = 133 → ¬OMA.S_oeis_a223735.P m
def H2 : Prop := ∀ m : ℕ, 130 < m → (m % 8 = 1 ∨ m % 8 = 2 ∨ m % 8 = 5) → m ≠ 133 → ¬OMA.S_oeis_a223735.P m
theorem main : H1 → H2 → OMA.R_oeis_a223735_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 133
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a223735_R1_H2_R1
