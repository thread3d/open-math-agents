import OMAReductions.R_Erdos890_erdos_890_parts_a_R2
import Mathlib

open Filter Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos890_erdos_890_parts_a_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k = 1 → ∀ N₀ : ℕ, ∃ n : ℕ, N₀ ≤ n ∧ ∑ i ∈ range k, Erdos890.omegaGt k (n + i) ≤ k
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≠ 1 → ∀ N₀ : ℕ, ∃ n : ℕ, N₀ ≤ n ∧ ∑ i ∈ range k, Erdos890.omegaGt k (n + i) ≤ k
theorem main : H1 → H2 → OMA.R_Erdos890_erdos_890_parts_a_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos890_erdos_890_parts_a_R2_H2_R1
