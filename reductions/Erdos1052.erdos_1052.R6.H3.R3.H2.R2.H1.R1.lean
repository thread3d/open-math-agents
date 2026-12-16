import OMAReductions.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R2
import Mathlib

open OMA.R_Erdos1052_erdos_1052_R6_H3_R3 (one_add_two_pow_dvd)

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 2 ≤ k → k = 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ (2 ^ k) + 1 ∧ 2 ^ (k + 2) ∣ q - 1 ∧ q % 48 = 17
def H2 : Prop := ∀ k : ℕ, 2 ≤ k → k ≠ 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ (2 ^ k) + 1 ∧ 2 ^ (k + 2) ∣ q - 1 ∧ q % 48 = 17
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R2.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R2_H1_R1
