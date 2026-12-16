import OMAReductions.R_Erdos1052_erdos_1052_R4_H1_R3_H2_R2_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R4_H1_R3_H2_R2_H1_R1_H1_R1

def H1 : Prop := ∀ j : ℕ, 2 ≤ j → j = 1 → ∃ q : ℕ, q.Prime ∧ 3 < q ∧ q ∣ 2 ^ (3 ^ j) + 1 ∧ ¬ q ∣ 2 ^ (3 ^ (j - 1)) + 1
def H2 : Prop := ∀ j : ℕ, 2 ≤ j → j ≠ 1 → ∃ q : ℕ, q.Prime ∧ 3 < q ∧ q ∣ 2 ^ (3 ^ j) + 1 ∧ ¬ q ∣ 2 ^ (3 ^ (j - 1)) + 1
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R4_H1_R3_H2_R2_H1_R1.H1 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_Erdos1052_erdos_1052_R4_H1_R3_H2_R2_H1_R1_H1_R1
