import OMAReductions.R_RiemannHypothesis_lagarias_criterion_R1_H1_R2
import Mathlib

open Real Finset Filter
open scoped Topology ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_RiemannHypothesis_lagarias_criterion_R1_H1_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n ≤ 5040 → n = 2 → (σ 1 n : ℝ) < harmonic n + exp (harmonic n) * log (harmonic n)
def H2 : Prop := ∀ n : ℕ, 1 < n → n ≤ 5040 → n ≠ 2 → (σ 1 n : ℝ) < harmonic n + exp (harmonic n) * log (harmonic n)
theorem main : H1 → H2 → OMA.R_RiemannHypothesis_lagarias_criterion_R1_H1_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_RiemannHypothesis_lagarias_criterion_R1_H1_R2_H1_R1
