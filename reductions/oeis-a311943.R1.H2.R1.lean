import OMAReductions.R_oeis_a311943_R1
import Mathlib

open OMA.S_oeis_a311943
open PowerSeries

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a311943_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 8 < n → n = 9 → (a n : ℤ) = a (n - 1) + a (n - 3) - 2 * a (n - 4) + a (n - 5) + a (n - 7) - a (n - 8)
def H2 : Prop := ∀ n : ℕ, 8 < n → n ≠ 9 → (a n : ℤ) = a (n - 1) + a (n - 3) - 2 * a (n - 4) + a (n - 5) + a (n - 7) - a (n - 8)
theorem main : H1 → H2 → OMA.R_oeis_a311943_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 9
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a311943_R1_H2_R1
