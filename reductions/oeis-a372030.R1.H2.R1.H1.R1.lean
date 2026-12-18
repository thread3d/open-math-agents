import OMAReductions.R_oeis_a372030_R1_H2_R1
import Mathlib

open OMA.S_oeis_a372030

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a372030_R1_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, 3 ≤ p → p ≤ 7 → p = 3 → ∀ T : ℕ, ∃ n : ℕ, 0 < n ∧ T ≤ a n ∧ p ∣ a n
def H2 : Prop := ∀ p : ℕ, 3 ≤ p → p ≤ 7 → p ≠ 3 → ∀ T : ℕ, ∃ n : ℕ, 0 < n ∧ T ≤ a n ∧ p ∣ a n
theorem main : H1 → H2 → OMA.R_oeis_a372030_R1_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a372030_R1_H2_R1_H1_R1
