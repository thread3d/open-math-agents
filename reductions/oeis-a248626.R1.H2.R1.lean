import OMAReductions.R_oeis_a248626_R1
import Mathlib

open OMA.S_oeis_a248626

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a248626_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 71 < n → n = 72 → ∃ m : ℕ, 1 ≤ m ∧ nthPrime (m + n) ∣ (2 ^ m - 1)
def H2 : Prop := ∀ n : ℕ, 71 < n → n ≠ 72 → ∃ m : ℕ, 1 ≤ m ∧ nthPrime (m + n) ∣ (2 ^ m - 1)
theorem main : H1 → H2 → OMA.R_oeis_a248626_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 72
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a248626_R1_H2_R1
