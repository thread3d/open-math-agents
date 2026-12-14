import OMAReductions.R_oeis_a236460_R1
import Mathlib

open OMA.S_oeis_a236460

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a236460_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → 211 < n → n = 212 → ∃ k m : ℕ, Counted n k m
def H2 : Prop := ∀ n : ℕ, 100 < n → 211 < n → n ≠ 212 → ∃ k m : ℕ, Counted n k m
theorem main : H1 → H2 → OMA.R_oeis_a236460_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 212
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a236460_R1_H2_R1
