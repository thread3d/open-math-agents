import OMAReductions.R_Hilbert5_hilbert_fifth_problem_R2
import Mathlib

open Set Topology Filter TopologicalSpace
open scoped Manifold ContDiff Pointwise Classical

/-! Split at the least admissible value. -/

namespace OMA.R_Hilbert5_hilbert_fifth_problem_R2_H2_R1

def H1 : Prop := ∀ (n : ℕ), 2 ≤ n → n = 1 → ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] [ConnectedSpace H] [ChartedSpace (EuclideanSpace ℝ (Fin n)) H], Nonempty (LieGroupPresentation H n)
def H2 : Prop := ∀ (n : ℕ), 2 ≤ n → n ≠ 1 → ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] [ConnectedSpace H] [ChartedSpace (EuclideanSpace ℝ (Fin n)) H], Nonempty (LieGroupPresentation H n)
theorem main : H1 → H2 → OMA.R_Hilbert5_hilbert_fifth_problem_R2.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Hilbert5_hilbert_fifth_problem_R2_H2_R1
