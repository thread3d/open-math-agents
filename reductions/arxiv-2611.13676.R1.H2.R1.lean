import OMAReductions.R_arxiv_2611_13676_R1
import Mathlib

open OMA.S_arxiv_2611_13676

/-! Split at the least admissible d. -/

namespace OMA.R_arxiv_2611_13676_R1_H2_R1

def H1 : Prop := ∀ d : ℕ, 2 ≤ d → d = 2 → ∀ u : ℕ → ℕ, IsSubstitutionWord (2 * d - 1) u → asymptoticExponent u ≤ repetitionThreshold d
def H2 : Prop := ∀ d : ℕ, 2 ≤ d → d ≠ 2 → ∀ u : ℕ → ℕ, IsSubstitutionWord (2 * d - 1) u → asymptoticExponent u ≤ repetitionThreshold d
theorem main : H1 → H2 → OMA.R_arxiv_2611_13676_R1.H2 := by
  intro hA hB d hd
  by_cases h : d = 2
  · exact hA d hd h
  · exact hB d hd h
end OMA.R_arxiv_2611_13676_R1_H2_R1
