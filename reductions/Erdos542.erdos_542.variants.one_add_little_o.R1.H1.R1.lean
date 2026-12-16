import OMAReductions.R_Erdos542_erdos_542_variants_one_add_little_o_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 12 ≤ n → n = 12 → ∑ m ∈ (Finset.Icc 1 n).filter (fun m => n < 2 * m ∧ m % 3 ≠ 0), (1 : ℝ) / m + ∑ b ∈ (Finset.Icc 1 n).filter (fun b => n < 3 * b ∧ 2 * b ≤ n ∧ b % 3 ≠ 0), (1 : ℝ) / (2 * b) ≤ 2 / 3
def H2 : Prop := ∀ n : ℕ, 12 ≤ n → n ≠ 12 → ∑ m ∈ (Finset.Icc 1 n).filter (fun m => n < 2 * m ∧ m % 3 ≠ 0), (1 : ℝ) / m + ∑ b ∈ (Finset.Icc 1 n).filter (fun b => n < 3 * b ∧ 2 * b ≤ n ∧ b % 3 ≠ 0), (1 : ℝ) / (2 * b) ≤ 2 / 3
theorem main : H1 → H2 → OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 12
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos542_erdos_542_variants_one_add_little_o_R1_H1_R1
