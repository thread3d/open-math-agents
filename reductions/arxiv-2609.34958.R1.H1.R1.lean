import OMAReductions.R_arxiv_2609_34958_R1
import Mathlib

open MeasureTheory
open scoped ContDiff ENNReal Pointwise
open OMA.S_arxiv_2609_34958

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2609_34958_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 5 ≤ n → n = 5 → (quotients n).Nonempty
def H2 : Prop := ∀ n : ℕ, 5 ≤ n → n ≠ 5 → (quotients n).Nonempty
theorem main : H1 → H2 → OMA.R_arxiv_2609_34958_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 5
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_arxiv_2609_34958_R1_H1_R1
