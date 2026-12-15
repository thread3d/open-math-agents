import OMAReductions.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H1_R1
import Mathlib

open PoincareConjecture
open scoped Manifold ContDiff EuclideanGeometry ContinuousMap

/-! Split at the least admissible value. -/

namespace OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → k = 2 → 15 ≤ 2 ^ (2 * k - 2) * (2 ^ (2 * k - 1) - 1) * (|4 * bernoulli (2 * k) / (k : ℚ)|).num.natAbs / 2 + 1
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → k ≠ 2 → 15 ≤ 2 ^ (2 * k - 2) * (2 ^ (2 * k - 1) - 1) * (|4 * bernoulli (2 * k) / (k : ℚ)|).num.natAbs / 2 + 1
theorem main : H1 → H2 → OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H1_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 2
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H1_R1_H1_R1
