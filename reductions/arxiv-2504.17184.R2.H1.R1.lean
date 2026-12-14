import OMAReductions.R_arxiv_2504_17184_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2504_17184_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 6 ≤ m → m = 6 → ¬ ∃ X : Finset (EuclideanSpace ℝ (Fin 4)), OMA.S_arxiv_2504_17184.IsStiff 4 m X
def H2 : Prop := ∀ m : ℕ, 6 ≤ m → m ≠ 6 → ¬ ∃ X : Finset (EuclideanSpace ℝ (Fin 4)), OMA.S_arxiv_2504_17184.IsStiff 4 m X
theorem main : H1 → H2 → OMA.R_arxiv_2504_17184_R2.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 6
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_arxiv_2504_17184_R2_H1_R1
