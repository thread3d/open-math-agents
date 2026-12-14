import OMAReductions.R_oeis_a236573_R2
import Mathlib

open OMA.S_oeis_a236573

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a236573_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 712 < n → n ≤ 2453 → n = 713 → ∃ k m : ℕ, Counted n k m
def H2 : Prop := ∀ n : ℕ, 712 < n → n ≤ 2453 → n ≠ 713 → ∃ k m : ℕ, Counted n k m
theorem main : H1 → H2 → OMA.R_oeis_a236573_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 713
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a236573_R2_H1_R1
