import OMAReductions.R_oeis_a101349_R2
import Mathlib

open OMA.S_oeis_a101349

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a101349_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → 27000000 ≤ prime (n + 1) → n = 1 → a n ≤ 1
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → 27000000 ≤ prime (n + 1) → n ≠ 1 → a n ≤ 1
theorem main : H1 → H2 → OMA.R_oeis_a101349_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a101349_R2_H2_R1
