import OMAReductions.R_oeis_a290653_R3
import Mathlib

open OMA.S_oeis_a290653 Set

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a290653_R3_H2_R1

def H1 : Prop := ∀ n : ℕ, 10 < n → n < 15 → n = 11 → ¬ HasPerfectDissection n
def H2 : Prop := ∀ n : ℕ, 10 < n → n < 15 → n ≠ 11 → ¬ HasPerfectDissection n
theorem main : H1 → H2 → OMA.R_oeis_a290653_R3.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 11
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a290653_R3_H2_R1
