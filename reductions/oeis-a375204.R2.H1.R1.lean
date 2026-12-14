import OMAReductions.R_oeis_a375204_R2
import Mathlib

open OMA.S_oeis_a375204

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a375204_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 753 < n → ¬ 4 ∣ n → n = 754 → 6 * (a n).toNat ^ 2 ≤ n
def H2 : Prop := ∀ n : ℕ, 753 < n → ¬ 4 ∣ n → n ≠ 754 → 6 * (a n).toNat ^ 2 ≤ n
theorem main : H1 → H2 → OMA.R_oeis_a375204_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 754
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a375204_R2_H1_R1
