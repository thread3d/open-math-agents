import OMAReductions.R_PoincareConjecture_poincare_conjecture_variants_dimension_ge_five_R1
import Mathlib

open AlgebraicTopology CategoryTheory Limits
open scoped ContinuousMap

/-! Split at the least admissible value. -/

namespace OMA.R_PoincareConjecture_poincare_conjecture_variants_dimension_ge_five_R1_H1_R1

def H1 : Prop := ∀ (n : ℕ), 5 ≤ n → n = 5 → ¬ IsZero (((singularHomologyFunctor AddCommGrpCat n).obj (AddCommGrpCat.of ℤ)).obj (TopCat.of (Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1)))
def H2 : Prop := ∀ (n : ℕ), 5 ≤ n → n ≠ 5 → ¬ IsZero (((singularHomologyFunctor AddCommGrpCat n).obj (AddCommGrpCat.of ℤ)).obj (TopCat.of (Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1)))
theorem main : H1 → H2 → OMA.R_PoincareConjecture_poincare_conjecture_variants_dimension_ge_five_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 5
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_PoincareConjecture_poincare_conjecture_variants_dimension_ge_five_R1_H1_R1
