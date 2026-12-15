import OMAReductions.R_oeis_a245159_R1
import Mathlib

open OMA.S_oeis_a245159
open PowerSeries

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a245159_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n = 2 → (a n : ℚ) = (-3375 - 525 * 2 ^ (4 + n) - 1300 * 3 ^ n + 3 * 5 ^ n + 100 * (297 + 9 * 2 ^ (2 + n) + 2 * 3 ^ n) * n) / 43200
def H2 : Prop := ∀ n : ℕ, 1 < n → n ≠ 2 → (a n : ℚ) = (-3375 - 525 * 2 ^ (4 + n) - 1300 * 3 ^ n + 3 * 5 ^ n + 100 * (297 + 9 * 2 ^ (2 + n) + 2 * 3 ^ n) * n) / 43200
theorem main : H1 → H2 → OMA.R_oeis_a245159_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a245159_R1_H2_R1
