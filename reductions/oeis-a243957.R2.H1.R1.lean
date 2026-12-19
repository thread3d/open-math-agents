import OMAReductions.R_oeis_a243957_R2
import Mathlib

open OMA.S_oeis_a243957

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a243957_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 36 < n → n % 6 = 0 → (f n).Prime → n = 42 → ¬ (2 ^ f n - 1).Prime
def H2 : Prop := ∀ n : ℕ, 36 < n → n % 6 = 0 → (f n).Prime → n ≠ 42 → ¬ (2 ^ f n - 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a243957_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 42
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a243957_R2_H1_R1
