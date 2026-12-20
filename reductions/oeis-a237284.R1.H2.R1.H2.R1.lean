import OMAReductions.R_oeis_a237284_R1_H2_R1
import Mathlib

open OMA.S_oeis_a237284

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a237284_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 278 < n → a n = 1 → n = 279 → n ∈ ({3, 6, 13, 16, 19, 28, 34, 40, 61, 166, 278} : Finset ℕ)
def H2 : Prop := ∀ n : ℕ, 278 < n → a n = 1 → n ≠ 279 → n ∈ ({3, 6, 13, 16, 19, 28, 34, 40, 61, 166, 278} : Finset ℕ)
theorem main : H1 → H2 → OMA.R_oeis_a237284_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 279
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a237284_R1_H2_R1_H2_R1
