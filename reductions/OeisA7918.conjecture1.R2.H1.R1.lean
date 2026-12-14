import OMAReductions.R_OeisA7918_conjecture1_R2
import Mathlib

open OeisA7918

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA7918_conjecture1_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n ≤ 20 → n = 1 → ∃ d, isApOfNPrimes n (a n) d
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≤ 20 → n ≠ 1 → ∃ d, isApOfNPrimes n (a n) d
theorem main : H1 → H2 → OMA.R_OeisA7918_conjecture1_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA7918_conjecture1_R2_H1_R1
