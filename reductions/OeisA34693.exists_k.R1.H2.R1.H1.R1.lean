import OMAReductions.R_OeisA34693_exists_k_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA34693_exists_k_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2000 < n → n ≤ 5000 → n = 2001 → ∃ k < n, (n * k + 1).Prime
def H2 : Prop := ∀ n : ℕ, 2000 < n → n ≤ 5000 → n ≠ 2001 → ∃ k < n, (n * k + 1).Prime
theorem main : H1 → H2 → OMA.R_OeisA34693_exists_k_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA34693_exists_k_R1_H2_R1_H1_R1
