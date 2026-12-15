import OMAReductions.R_Erdos388_erdos_388_R1_H1_R2_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos388_erdos_388_R1_H1_R2_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3 < k → k = 4 → {p : ℕ × ℕ | p.1 + k ≤ p.2 ∧ ∏ i ∈ Finset.Icc 1 k, (p.1 + i) = ∏ j ∈ Finset.Icc 1 k, (p.2 + j)}.Finite
def H2 : Prop := ∀ k : ℕ, 3 < k → k ≠ 4 → {p : ℕ × ℕ | p.1 + k ≤ p.2 ∧ ∏ i ∈ Finset.Icc 1 k, (p.1 + i) = ∏ j ∈ Finset.Icc 1 k, (p.2 + j)}.Finite
theorem main : H1 → H2 → OMA.R_Erdos388_erdos_388_R1_H1_R2_H1_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 4
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos388_erdos_388_R1_H1_R2_H1_R1_H1_R1
