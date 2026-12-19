import OMAReductions.R_oeis_a373860_R2
import Mathlib

open OMA.S_oeis_a373860
open Filter

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a373860_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → a n = n → n = 1 → n ∈ ({1, 2, 3, 4, 16, 32, 124} : Set ℕ)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → a n = n → n ≠ 1 → n ∈ ({1, 2, 3, 4, 16, 32, 124} : Set ℕ)
theorem main : H1 → H2 → OMA.R_oeis_a373860_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a373860_R2_H2_R1
