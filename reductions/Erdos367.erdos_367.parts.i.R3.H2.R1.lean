import OMAReductions.R_Erdos367_erdos_367_parts_i_R3
import Mathlib

open Asymptotics Filter

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos367_erdos_367_parts_i_R3_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → ∀ j : ℕ, ∃ N : ℕ, ∀ n ≥ N, 1 ≤ ∏ m ∈ Finset.Ico n (n + k), Erdos367.B 2 m ∧ (∏ m ∈ Finset.Ico n (n + k), Erdos367.B 2 m) ^ (j + 1) ≤ n ^ (2 * (j + 1) + 1)
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → ∀ j : ℕ, ∃ N : ℕ, ∀ n ≥ N, 1 ≤ ∏ m ∈ Finset.Ico n (n + k), Erdos367.B 2 m ∧ (∏ m ∈ Finset.Ico n (n + k), Erdos367.B 2 m) ^ (j + 1) ≤ n ^ (2 * (j + 1) + 1)
theorem main : H1 → H2 → OMA.R_Erdos367_erdos_367_parts_i_R3.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos367_erdos_367_parts_i_R3_H2_R1
