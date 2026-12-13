import OMAReductions.R_oeis_a179831_R1
import Mathlib

open OMA.S_oeis_a179831

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a179831_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 164 < n → n = 165 → entry n = true
def H2 : Prop := ∀ n : ℕ, 164 < n → n ≠ 165 → entry n = true
theorem main : H1 → H2 → OMA.R_oeis_a179831_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 165
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a179831_R1_H3_R1
