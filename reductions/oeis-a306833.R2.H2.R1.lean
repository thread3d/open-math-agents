import OMAReductions.R_oeis_a306833_R2
import Mathlib

open OMA.S_oeis_a306833

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a306833_R2_H2_R1

def H1 : Prop := ∀ c : ℕ, 2000 < c → c = 2001 → ∃ n : ℕ, Even (next^[n] c)
def H2 : Prop := ∀ c : ℕ, 2000 < c → c ≠ 2001 → ∃ n : ℕ, Even (next^[n] c)
theorem main : H1 → H2 → OMA.R_oeis_a306833_R2.H2 := by
  intro hA hB c
  intro h1
  by_cases h : c = 2001
  · exact hA c h1 h
  · exact hB c h1 h
end OMA.R_oeis_a306833_R2_H2_R1
