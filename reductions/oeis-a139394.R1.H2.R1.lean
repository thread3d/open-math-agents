import OMAReductions.R_oeis_a139394_R1
import Mathlib

open OMA.S_oeis_a139394

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a139394_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000 < n → n = 3001 → (n ∈ ({1, 2, 3, 6, 24} : Finset ℕ) → a n = 0) ∧ (n ∉ ({1, 2, 3, 6, 24} : Finset ℕ) → 0 < a n)
def H2 : Prop := ∀ n : ℕ, 3000 < n → n ≠ 3001 → (n ∈ ({1, 2, 3, 6, 24} : Finset ℕ) → a n = 0) ∧ (n ∉ ({1, 2, 3, 6, 24} : Finset ℕ) → 0 < a n)
theorem main : H1 → H2 → OMA.R_oeis_a139394_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a139394_R1_H2_R1
