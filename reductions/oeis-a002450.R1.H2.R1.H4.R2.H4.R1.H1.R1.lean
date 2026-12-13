import OMAReductions.R_oeis_a002450_R1_H2_R1_H4_R2_H4_R1
import Mathlib

open OMA.S_oeis_a002450

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002450_R1_H2_R1_H4_R2_H4_R1_H1_R1

def H1 : Prop := ∀ c : ℕ, 1 ≤ c → c = 1 → ∃ t : ℕ, collatz^[t] (19683 * c - 1) < 512 * c - 1
def H2 : Prop := ∀ c : ℕ, 1 ≤ c → c ≠ 1 → ∃ t : ℕ, collatz^[t] (19683 * c - 1) < 512 * c - 1
theorem main : H1 → H2 → OMA.R_oeis_a002450_R1_H2_R1_H4_R2_H4_R1.H1 := by
  intro hA hB c
  intro h1
  by_cases h : c = 1
  · exact hA c h1 h
  · exact hB c h1 h
end OMA.R_oeis_a002450_R1_H2_R1_H4_R2_H4_R1_H1_R1
