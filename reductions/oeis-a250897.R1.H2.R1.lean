import OMAReductions.R_oeis_a250897_R1
import Mathlib

open OMA.S_oeis_a250897
open PowerSeries

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a250897_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 2 < n → n = 3 → (a n : ℚ) = -17515 / 4 + 4833 * (2 : ℚ) ^ ((n : ℤ) - 1) + 198025 * (3 : ℚ) ^ ((n : ℤ) - 3) / 4 + (23737 / 2 - 28323 * (2 : ℚ) ^ ((n : ℤ) - 5)) * n + (5071 + 53217 * (2 : ℚ) ^ ((n : ℤ) - 5)) * n ^ 2
def H2 : Prop := ∀ n : ℕ, 2 < n → n ≠ 3 → (a n : ℚ) = -17515 / 4 + 4833 * (2 : ℚ) ^ ((n : ℤ) - 1) + 198025 * (3 : ℚ) ^ ((n : ℤ) - 3) / 4 + (23737 / 2 - 28323 * (2 : ℚ) ^ ((n : ℤ) - 5)) * n + (5071 + 53217 * (2 : ℚ) ^ ((n : ℤ) - 5)) * n ^ 2
theorem main : H1 → H2 → OMA.R_oeis_a250897_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a250897_R1_H2_R1
