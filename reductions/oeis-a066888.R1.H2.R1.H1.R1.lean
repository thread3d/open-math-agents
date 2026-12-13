import OMAReductions.R_oeis_a066888_R1_H2_R1
import Mathlib

open OMA.S_oeis_a066888

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a066888_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 40 < n → n ≤ 80 → n = 41 → 0 < a n
def H2 : Prop := ∀ n : ℕ, 40 < n → n ≤ 80 → n ≠ 41 → 0 < a n
theorem main : H1 → H2 → OMA.R_oeis_a066888_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 41
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a066888_R1_H2_R1_H1_R1
