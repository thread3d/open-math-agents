import OMAReductions.R_arxiv_2603_17434_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2603_17434_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → n = 2 → (OMA.S_arxiv_2603_17434.setA n).card ≤ Set.ncard {k : ℕ | 2 ≤ k ∧ ∃ j : ℕ, (Polynomial.Chebyshev.S ℤ (j : ℤ)).eval (k : ℤ) = (n : ℤ)}
def H2 : Prop := ∀ n : ℕ, 1 < n → n ≠ 2 → (OMA.S_arxiv_2603_17434.setA n).card ≤ Set.ncard {k : ℕ | 2 ≤ k ∧ ∃ j : ℕ, (Polynomial.Chebyshev.S ℤ (j : ℤ)).eval (k : ℤ) = (n : ℤ)}
theorem main : H1 → H2 → OMA.R_arxiv_2603_17434_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_arxiv_2603_17434_R1_H1_R1
