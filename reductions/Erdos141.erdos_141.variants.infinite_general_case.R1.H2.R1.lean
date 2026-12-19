import OMAReductions.R_Erdos141_erdos_141_variants_infinite_general_case_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos141_erdos_141_variants_infinite_general_case_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → (∀ N : ℕ, ∃ p m : ℕ, N ≤ p ∧ k < p ∧ 0 < m ∧ (∀ i < k, Nat.Prime (p + i * (m * ∏ q ∈ (Finset.Icc 1 k).filter Nat.Prime, q))) ∧ (∀ i < k - 1, ∀ r : ℕ, p + i * (m * ∏ q ∈ (Finset.Icc 1 k).filter Nat.Prime, q) < r → r < p + (i + 1) * (m * ∏ q ∈ (Finset.Icc 1 k).filter Nat.Prime, q) → ¬ Nat.Prime r))
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → (∀ N : ℕ, ∃ p m : ℕ, N ≤ p ∧ k < p ∧ 0 < m ∧ (∀ i < k, Nat.Prime (p + i * (m * ∏ q ∈ (Finset.Icc 1 k).filter Nat.Prime, q))) ∧ (∀ i < k - 1, ∀ r : ℕ, p + i * (m * ∏ q ∈ (Finset.Icc 1 k).filter Nat.Prime, q) < r → r < p + (i + 1) * (m * ∏ q ∈ (Finset.Icc 1 k).filter Nat.Prime, q) → ¬ Nat.Prime r))
theorem main : H1 → H2 → OMA.R_Erdos141_erdos_141_variants_infinite_general_case_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos141_erdos_141_variants_infinite_general_case_R1_H2_R1
