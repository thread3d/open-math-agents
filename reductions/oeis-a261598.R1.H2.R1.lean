import OMAReductions.R_oeis_a261598_R1
import Mathlib

open OMA.S_oeis_a261598

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a261598_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 8000 < n → n = 8001 → digitProduct n = 0
def H2 : Prop := ∀ n : ℕ, 8000 < n → n ≠ 8001 → digitProduct n = 0
theorem main : H1 → H2 → OMA.R_oeis_a261598_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 8001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a261598_R1_H2_R1
