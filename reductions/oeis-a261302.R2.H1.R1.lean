import OMAReductions.R_oeis_a261302_R2
import Mathlib

open OMA.S_oeis_a261302 (a)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a261302_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → a n = 1 → n = 101 → (2 * n + 3).Prime
def H2 : Prop := ∀ n : ℕ, 100 < n → a n = 1 → n ≠ 101 → (2 * n + 3).Prime
theorem main : H1 → H2 → OMA.R_oeis_a261302_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 101
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a261302_R2_H1_R1
