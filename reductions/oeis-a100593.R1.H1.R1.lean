import OMAReductions.R_oeis_a100593_R1
import Mathlib

open OMA.S_oeis_a100593

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a100593_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 33 < m → m = 34 → ways m ≠ 0
def H2 : Prop := ∀ m : ℕ, 33 < m → m ≠ 34 → ways m ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a100593_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 34
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a100593_R1_H1_R1
