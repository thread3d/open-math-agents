import OMAReductions.R_oeis_a344020_R1
import Mathlib

open OMA.S_oeis_a344020

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a344020_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → (a n).Prime ∧ a n % 4 = 1 ∧ IsSquare (((∏ i ∈ Finset.Icc 2 (n - 1), a i : ℕ) : ZMod (a n))) ∧ (((∏ i ∈ Finset.Icc 2 (n - 1), a i : ℕ) : ZMod (a n))) ≠ 0
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → (a n).Prime ∧ a n % 4 = 1 ∧ IsSquare (((∏ i ∈ Finset.Icc 2 (n - 1), a i : ℕ) : ZMod (a n))) ∧ (((∏ i ∈ Finset.Icc 2 (n - 1), a i : ℕ) : ZMod (a n))) ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a344020_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a344020_R1_H1_R1
