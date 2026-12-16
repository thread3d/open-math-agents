import OMAReductions.R_Arxiv_2501_03234_conjecture_4_2_R1_H2_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Arxiv_2501_03234_conjecture_4_2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 * 2 ^ 10 ≤ n → n = 3072 → (4 : ℚ) < ∑ k ∈ Finset.range n, (1 : ℚ) / (2 * (k : ℚ) + 1)
def H2 : Prop := ∀ n : ℕ, 3 * 2 ^ 10 ≤ n → n ≠ 3072 → (4 : ℚ) < ∑ k ∈ Finset.range n, (1 : ℚ) / (2 * (k : ℚ) + 1)
theorem main : H1 → H2 → OMA.R_Arxiv_2501_03234_conjecture_4_2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3072
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Arxiv_2501_03234_conjecture_4_2_R1_H2_R1_H2_R1
