import OMAReductions.R_OeisA233544_conjecture_1_R1_H1_R1
import Mathlib

open OeisA233544 ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA233544_conjecture_1_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 256 < n → n ≤ 10^8 → n % 2 = 1 → n = 257 → 0 < a n
def H2 : Prop := ∀ n : ℕ, 256 < n → n ≤ 10^8 → n % 2 = 1 → n ≠ 257 → 0 < a n
theorem main : H1 → H2 → OMA.R_OeisA233544_conjecture_1_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 257
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA233544_conjecture_1_R1_H1_R1_H2_R1
