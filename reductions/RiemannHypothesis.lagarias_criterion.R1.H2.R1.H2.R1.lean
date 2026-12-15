import OMAReductions.R_RiemannHypothesis_lagarias_criterion_R1_H2_R1
import Mathlib

open Real Filter
open scoped ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_RiemannHypothesis_lagarias_criterion_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 20 ≤ n → n = 20 → (harmonic n : ℝ) + exp (harmonic n) * log (harmonic n) ≤ exp eulerMascheroniConstant * n * log (log n) + 24 * n / log n
def H2 : Prop := ∀ n : ℕ, 20 ≤ n → n ≠ 20 → (harmonic n : ℝ) + exp (harmonic n) * log (harmonic n) ≤ exp eulerMascheroniConstant * n * log (log n) + 24 * n / log n
theorem main : H1 → H2 → OMA.R_RiemannHypothesis_lagarias_criterion_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 20
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_RiemannHypothesis_lagarias_criterion_R1_H2_R1_H2_R1
