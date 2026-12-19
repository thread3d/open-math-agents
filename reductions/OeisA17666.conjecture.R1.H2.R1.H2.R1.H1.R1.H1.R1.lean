import OMAReductions.R_OeisA17666_conjecture_R1_H2_R1_H2_R1_H1_R1
import Mathlib

open ArithmeticFunction
open scoped ArithmeticFunction.sigma BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA17666_conjecture_R1_H2_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 3 ∣ m → 8 ≤ m.primeFactors.card → m = 3 → σ 1 (m ^ 2) ≠ 3 * m ^ 2
def H2 : Prop := ∀ m : ℕ, Odd m → 3 ∣ m → 8 ≤ m.primeFactors.card → m ≠ 3 → σ 1 (m ^ 2) ≠ 3 * m ^ 2
theorem main : H1 → H2 → OMA.R_OeisA17666_conjecture_R1_H2_R1_H2_R1_H1_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 3
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_OeisA17666_conjecture_R1_H2_R1_H2_R1_H1_R1_H1_R1
