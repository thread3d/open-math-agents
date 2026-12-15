import OMAReductions.R_oeis_a048200_R1
import Mathlib

open OMA.S_oeis_a048200

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a048200_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → (Even n → 4 * a n + 8 * n ≤ 3 * n ^ 2) ∧ (Odd n → 4 * a n + 10 * n ≤ 3 * n ^ 2 + 15)
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → (Even n → 4 * a n + 8 * n ≤ 3 * n ^ 2) ∧ (Odd n → 4 * a n + 10 * n ≤ 3 * n ^ 2 + 15)
theorem main : H1 → H2 → OMA.R_oeis_a048200_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a048200_R1_H2_R1
