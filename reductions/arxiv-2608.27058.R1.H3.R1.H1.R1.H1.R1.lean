import OMAReductions.R_arxiv_2608_27058_R1_H3_R1_H1_R1
import Mathlib

open OMA.S_arxiv_2608_27058

/-! Split at the least admissible value. -/

namespace OMA.R_arxiv_2608_27058_R1_H3_R1_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → 2 * k < 3 + (3 : ℕ) ^ 2 * Nat.lcm (3 - 1) 4 → k = 1 → ¬ ((3 : ℕ) ^ 2 ∣ zigzag (2 * k) ∧ (3 : ℕ) ^ 2 ∣ zigzag (2 * k + 1))
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → 2 * k < 3 + (3 : ℕ) ^ 2 * Nat.lcm (3 - 1) 4 → k ≠ 1 → ¬ ((3 : ℕ) ^ 2 ∣ zigzag (2 * k) ∧ (3 : ℕ) ^ 2 ∣ zigzag (2 * k + 1))
theorem main : H1 → H2 → OMA.R_arxiv_2608_27058_R1_H3_R1_H1_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_arxiv_2608_27058_R1_H3_R1_H1_R1_H1_R1
