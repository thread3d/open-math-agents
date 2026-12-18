import OMAReductions.R_oeis_a225551_R2
import Mathlib

open OMA.S_oeis_a225551

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a225551_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 18 ≤ n → n = 18 → 2 * (n : ℤ) - 3 - ((n / 2 : ℕ) : ℤ) ≤ (a n : ℤ)
def H2 : Prop := ∀ n : ℕ, 18 ≤ n → n ≠ 18 → 2 * (n : ℤ) - 3 - ((n / 2 : ℕ) : ℤ) ≤ (a n : ℤ)
theorem main : H1 → H2 → OMA.R_oeis_a225551_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 18
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a225551_R2_H1_R1
