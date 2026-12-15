import OMAReductions.R_oeis_a380415_R2
import Mathlib

open OMA.S_oeis_a380415

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a380415_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n < 400 → n = 1 → (a n ∈ ({1, 2, 6, 12, 18, 20, 22, 36, 42, 48, 72, 96, 108} : Finset ℕ) ∧ (320 ≤ n → a n = 20))
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n < 400 → n ≠ 1 → (a n ∈ ({1, 2, 6, 12, 18, 20, 22, 36, 42, 48, 72, 96, 108} : Finset ℕ) ∧ (320 ≤ n → a n = 20))
theorem main : H1 → H2 → OMA.R_oeis_a380415_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a380415_R2_H1_R1
