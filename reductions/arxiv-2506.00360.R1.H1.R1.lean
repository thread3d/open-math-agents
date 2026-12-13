import OMAReductions.R_arxiv_2506_00360_R1
import Mathlib

open OMA.S_arxiv_2506_00360

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2506_00360_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 5 ≤ n → (n * (n - 1) / 2 + 1) ∣ Nat.factorial n → n = 5 → ¬ Tiles (insert 1 (transpositions n))
def H2 : Prop := ∀ n : ℕ, 5 ≤ n → (n * (n - 1) / 2 + 1) ∣ Nat.factorial n → n ≠ 5 → ¬ Tiles (insert 1 (transpositions n))
theorem main : H1 → H2 → OMA.R_arxiv_2506_00360_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_arxiv_2506_00360_R1_H1_R1
