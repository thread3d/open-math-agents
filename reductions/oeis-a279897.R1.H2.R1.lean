import OMAReductions.R_oeis_a279897_R1
import Mathlib

open OMA.S_oeis_a279897
open PowerSeries Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279897_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 < n → n = 4 → (a n : ℚ) = (1280 * (-1) ^ n + 31 * 2 ^ (2 + n) - 264 * (-1) ^ n * n + 33 * 2 ^ n * n) / 216
def H2 : Prop := ∀ n : ℕ, 3 < n → n ≠ 4 → (a n : ℚ) = (1280 * (-1) ^ n + 31 * 2 ^ (2 + n) - 264 * (-1) ^ n * n + 33 * 2 ^ n * n) / 216
theorem main : H1 → H2 → OMA.R_oeis_a279897_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a279897_R1_H2_R1
