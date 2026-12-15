import OMAReductions.R_CunninghamChain_infinitely_many_secondKind_chains_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_CunninghamChain_infinitely_many_secondKind_chains_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → k = 2 → ∀ B : ℕ, ∃ m : ℕ, B ≤ m ∧ (∀ i < k, (6 * 2 ^ i * m + 1).Prime) ∧ ¬ (6 * 2 ^ k * m + 1).Prime
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → k ≠ 2 → ∀ B : ℕ, ∃ m : ℕ, B ≤ m ∧ (∀ i < k, (6 * 2 ^ i * m + 1).Prime) ∧ ¬ (6 * 2 ^ k * m + 1).Prime
theorem main : H1 → H2 → OMA.R_CunninghamChain_infinitely_many_secondKind_chains_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 2
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_CunninghamChain_infinitely_many_secondKind_chains_R1_H2_R1_H2_R1
