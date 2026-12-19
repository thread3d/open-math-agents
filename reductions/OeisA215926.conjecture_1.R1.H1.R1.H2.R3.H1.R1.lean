import OMAReductions.R_OeisA215926_conjecture_1_R1_H1_R1_H2_R3
import Mathlib

open ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA215926_conjecture_1_R1_H1_R1_H2_R3_H1_R1

def H1 : Prop := ∀ b : ℕ, Odd b → 1 < b → b.primeFactors.card = 5 → b = 3 → 1 + σ 1 (b ^ 2) ≠ 2 * b ^ 2
def H2 : Prop := ∀ b : ℕ, Odd b → 1 < b → b.primeFactors.card = 5 → b ≠ 3 → 1 + σ 1 (b ^ 2) ≠ 2 * b ^ 2
theorem main : H1 → H2 → OMA.R_OeisA215926_conjecture_1_R1_H1_R1_H2_R3.H1 := by
  intro hA hB b
  intro h1
  intro h2
  intro h3
  by_cases h : b = 3
  · exact hA b h1 h2 h3 h
  · exact hB b h1 h2 h3 h
end OMA.R_OeisA215926_conjecture_1_R1_H1_R1_H2_R3_H1_R1
