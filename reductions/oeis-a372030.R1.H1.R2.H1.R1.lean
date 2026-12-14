import OMAReductions.R_oeis_a372030_R1_H1_R2
import Mathlib

open OMA.S_oeis_a372030

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a372030_R1_H1_R2_H1_R1

def H1 : Prop := ∀ x : ℕ, 0 < x → x ≤ 400 → x = 1 → ∃ n : ℕ, 0 < n ∧ a n = x
def H2 : Prop := ∀ x : ℕ, 0 < x → x ≤ 400 → x ≠ 1 → ∃ n : ℕ, 0 < n ∧ a n = x
theorem main : H1 → H2 → OMA.R_oeis_a372030_R1_H1_R2.H1 := by
  intro hA hB x
  intro h1
  intro h2
  by_cases h : x = 1
  · exact hA x h1 h2 h
  · exact hB x h1 h2 h
end OMA.R_oeis_a372030_R1_H1_R2_H1_R1
