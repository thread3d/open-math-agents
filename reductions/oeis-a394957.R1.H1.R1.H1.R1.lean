import OMAReductions.R_oeis_a394957_R1_H1_R1
import Mathlib

open OMA.S_oeis_a394957

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a394957_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 20 < n → n ≤ 280 → (sumset n).card < (n / 2 + 2).choose 2 → n = 21 → n = 6 ∨ n = 7 ∨ n = 19 ∨ n = 52 ∨ ∃ d : ℕ, 4 ≤ d ∧ (n + 4 = d^2 ∨ n + 3 = d^2 ∨ n + 2 = d^2)
def H2 : Prop := ∀ n : ℕ, 20 < n → n ≤ 280 → (sumset n).card < (n / 2 + 2).choose 2 → n ≠ 21 → n = 6 ∨ n = 7 ∨ n = 19 ∨ n = 52 ∨ ∃ d : ℕ, 4 ≤ d ∧ (n + 4 = d^2 ∨ n + 3 = d^2 ∨ n + 2 = d^2)
theorem main : H1 → H2 → OMA.R_oeis_a394957_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 21
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a394957_R1_H1_R1_H1_R1
