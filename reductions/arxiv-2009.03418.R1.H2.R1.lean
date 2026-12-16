import OMAReductions.R_arxiv_2009_03418_R1
import Mathlib

open OMA.S_arxiv_2009_03418

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2009_03418_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → ∀ D : AdmissibleDrawing (completeGraph n), hill n ≤ crossingCount D
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → ∀ D : AdmissibleDrawing (completeGraph n), hill n ≤ crossingCount D
theorem main : H1 → H2 → OMA.R_arxiv_2009_03418_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_arxiv_2009_03418_R1_H2_R1
