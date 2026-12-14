import OMAReductions.R_arxiv_2402_02199_R1
import Mathlib

open OMA.S_arxiv_2402_02199

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2402_02199_R1_H1_R1

def H1 : Prop := ∀ d : ℕ, 2 ≤ d → d = 2 → proposedMaximum d ∈ codeSizes d
def H2 : Prop := ∀ d : ℕ, 2 ≤ d → d ≠ 2 → proposedMaximum d ∈ codeSizes d
theorem main : H1 → H2 → OMA.R_arxiv_2402_02199_R1.H1 := by
  intro hA hB d
  intro h1
  by_cases h : d = 2
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_arxiv_2402_02199_R1_H1_R1
