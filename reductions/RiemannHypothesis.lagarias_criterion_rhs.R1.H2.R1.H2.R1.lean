import OMAReductions.R_RiemannHypothesis_lagarias_criterion_rhs_R1_H2_R1
import Mathlib

open Real Finset Filter
open scoped Topology ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_RiemannHypothesis_lagarias_criterion_rhs_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 5040 < n → n < 131072 → 4 ≤ n.primeFactors.card → n = 5041 → (σ 1 n : ℝ) < exp eulerMascheroniConstant * n * log (log n)
def H2 : Prop := ∀ n : ℕ, 5040 < n → n < 131072 → 4 ≤ n.primeFactors.card → n ≠ 5041 → (σ 1 n : ℝ) < exp eulerMascheroniConstant * n * log (log n)
theorem main : H1 → H2 → OMA.R_RiemannHypothesis_lagarias_criterion_rhs_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 5041
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_RiemannHypothesis_lagarias_criterion_rhs_R1_H2_R1_H2_R1
