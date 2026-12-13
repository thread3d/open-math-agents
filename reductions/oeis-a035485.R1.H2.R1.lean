import OMAReductions.R_oeis_a035485_R1
import Mathlib

open OMA.S_oeis_a035485

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a035485_R1_H2_R1

def H1 : Prop := ∀ c : ℕ, 53 < c → c = 54 → ∃ n : ℕ, top n = c
def H2 : Prop := ∀ c : ℕ, 53 < c → c ≠ 54 → ∃ n : ℕ, top n = c
theorem main : H1 → H2 → OMA.R_oeis_a035485_R1.H2 := by
  intro hA hB c
  intro h1
  by_cases h : c = 54
  · exact hA c h1 h
  · exact hB c h1 h
end OMA.R_oeis_a035485_R1_H2_R1
