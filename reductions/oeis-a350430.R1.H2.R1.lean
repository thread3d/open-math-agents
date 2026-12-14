import OMAReductions.R_oeis_a350430_R1
import Mathlib

open OMA.S_oeis_a350430

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a350430_R1_H2_R1

def H1 : Prop := ∀ N : ℕ, 6 < N → N = 7 → reps N ≠ 6
def H2 : Prop := ∀ N : ℕ, 6 < N → N ≠ 7 → reps N ≠ 6
theorem main : H1 → H2 → OMA.R_oeis_a350430_R1.H2 := by
  intro hA hB N
  intro h1
  by_cases h : N = 7
  · exact hA N h1 h
  · exact hB N h1 h
end OMA.R_oeis_a350430_R1_H2_R1
