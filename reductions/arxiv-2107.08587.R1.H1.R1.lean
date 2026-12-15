import OMAReductions.R_arxiv_2107_08587_R1
import Mathlib

open OMA.S_arxiv_2107_08587

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2107_08587_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → ((2 : ℚ) ^ n * (1 + 8 * (c n : ℚ))) ∈ {t : ℚ | ∃ ε : B n, IsREPlus n ε ∧ ε ≠ 1 ∧ ε ≠ -1 ∧ t = Algebra.trace ℚ (B n) (ε ^ 2)}
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → ((2 : ℚ) ^ n * (1 + 8 * (c n : ℚ))) ∈ {t : ℚ | ∃ ε : B n, IsREPlus n ε ∧ ε ≠ 1 ∧ ε ≠ -1 ∧ t = Algebra.trace ℚ (B n) (ε ^ 2)}
theorem main : H1 → H2 → OMA.R_arxiv_2107_08587_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_arxiv_2107_08587_R1_H1_R1
