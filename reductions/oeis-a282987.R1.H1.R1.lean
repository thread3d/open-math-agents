import OMAReductions.R_oeis_a282987_R1
import Mathlib

open OMA.S_oeis_a282987

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282987_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 30 ≤ t → t = 30 → (∀ j : ℕ, j < 14 → cell 541 (t + 4) (j : ℤ) 0 = cell 541 t (j : ℤ) 0) ∧ (∀ j : ℕ, 14 ≤ j → j ≤ t + 4 → cell 541 (t + 4) (j : ℤ) 0 = cell 541 t ((j - 4 : ℕ) : ℤ) 0)
def H2 : Prop := ∀ t : ℕ, 30 ≤ t → t ≠ 30 → (∀ j : ℕ, j < 14 → cell 541 (t + 4) (j : ℤ) 0 = cell 541 t (j : ℤ) 0) ∧ (∀ j : ℕ, 14 ≤ j → j ≤ t + 4 → cell 541 (t + 4) (j : ℤ) 0 = cell 541 t ((j - 4 : ℕ) : ℤ) 0)
theorem main : H1 → H2 → OMA.R_oeis_a282987_R1.H1 := by
  intro hA hB t
  intro h1
  by_cases h : t = 30
  · exact hA t h1 h
  · exact hB t h1 h
end OMA.R_oeis_a282987_R1_H1_R1
