import OMAReductions.R_oeis_a243160_R1
import Mathlib

open OMA.S_oeis_a243160

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a243160_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 50 < n → (n + 1).Prime → n = 51 → ∃ k : ℕ, Prime (altSum k n)
def H2 : Prop := ∀ n : ℕ, 50 < n → (n + 1).Prime → n ≠ 51 → ∃ k : ℕ, Prime (altSum k n)
theorem main : H1 → H2 → OMA.R_oeis_a243160_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 51
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a243160_R1_H2_R1
