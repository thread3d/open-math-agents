import OMAReductions.R_oeis_a315368_R1
import Mathlib

open OMA.S_oeis_a315368
open PowerSeries

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a315368_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 16 < n → n = 17 → (a n : ℤ) = a (n - 1) - a (n - 3) + a (n - 4) - a (n - 6) + a (n - 7) + a (n - 9) - a (n - 10) + a (n - 12) - a (n - 13) + a (n - 15) - a (n - 16)
def H2 : Prop := ∀ n : ℕ, 16 < n → n ≠ 17 → (a n : ℤ) = a (n - 1) - a (n - 3) + a (n - 4) - a (n - 6) + a (n - 7) + a (n - 9) - a (n - 10) + a (n - 12) - a (n - 13) + a (n - 15) - a (n - 16)
theorem main : H1 → H2 → OMA.R_oeis_a315368_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 17
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a315368_R1_H2_R1
