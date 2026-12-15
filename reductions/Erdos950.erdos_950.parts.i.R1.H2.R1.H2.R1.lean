import OMAReductions.R_Erdos950_erdos_950_parts_i_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos950_erdos_950_parts_i_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → m = 1 → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ ∑ p ∈ (Finset.range n).filter Nat.Prime, (1 : ℚ) / (n - p : ℚ) ≤ 1 + 1 / (m : ℚ)
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → m ≠ 1 → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ ∑ p ∈ (Finset.range n).filter Nat.Prime, (1 : ℚ) / (n - p : ℚ) ≤ 1 + 1 / (m : ℚ)
theorem main : H1 → H2 → OMA.R_Erdos950_erdos_950_parts_i_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_Erdos950_erdos_950_parts_i_R1_H2_R1_H2_R1
