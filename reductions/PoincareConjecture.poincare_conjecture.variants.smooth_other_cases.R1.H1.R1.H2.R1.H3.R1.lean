import OMAReductions.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H2_R1
import Mathlib

open PoincareConjecture
open scoped Manifold ContDiff EuclideanGeometry ContinuousMap

/-! Split at the least admissible value. -/

namespace OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H2_R1_H3_R1

def H1 : Prop := ∀ j : ℕ, 8 ≤ j → j = 5 → ∃ (M₀ M₁ : Type) (_ : TopologicalSpace M₀) (_ : TopologicalSpace M₁) (_ : ChartedSpace (EuclideanSpace ℝ (Fin (2 ^ j - 3))) M₀) (_ : ChartedSpace (EuclideanSpace ℝ (Fin (2 ^ j - 3))) M₁) (_ : IsManifold (𝓡 (2 ^ j - 3)) ∞ M₀) (_ : IsManifold (𝓡 (2 ^ j - 3)) ∞ M₁), Nonempty (M₀ ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (2 ^ j - 3 + 1))) 1) ∧ Nonempty (M₁ ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (2 ^ j - 3 + 1))) 1) ∧ IsEmpty (M₀ ≃ₘ⟮𝓡 (2 ^ j - 3), 𝓡 (2 ^ j - 3)⟯ M₁)
def H2 : Prop := ∀ j : ℕ, 8 ≤ j → j ≠ 5 → ∃ (M₀ M₁ : Type) (_ : TopologicalSpace M₀) (_ : TopologicalSpace M₁) (_ : ChartedSpace (EuclideanSpace ℝ (Fin (2 ^ j - 3))) M₀) (_ : ChartedSpace (EuclideanSpace ℝ (Fin (2 ^ j - 3))) M₁) (_ : IsManifold (𝓡 (2 ^ j - 3)) ∞ M₀) (_ : IsManifold (𝓡 (2 ^ j - 3)) ∞ M₁), Nonempty (M₀ ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (2 ^ j - 3 + 1))) 1) ∧ Nonempty (M₁ ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (2 ^ j - 3 + 1))) 1) ∧ IsEmpty (M₀ ≃ₘ⟮𝓡 (2 ^ j - 3), 𝓡 (2 ^ j - 3)⟯ M₁)
theorem main : H1 → H2 → OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H2_R1.H3 := by
  intro hA hB j
  intro h1
  by_cases h : j = 5
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_PoincareConjecture_poincare_conjecture_variants_smooth_other_cases_R1_H1_R1_H2_R1_H3_R1
