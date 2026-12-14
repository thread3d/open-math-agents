import OMAReductions.R_Erdos1052_erdos_1052_R2_H1_R1_H1_R2_H2_R3
import Mathlib

open scoped BigOperators
open OMA.R_Erdos1052_erdos_1052_R2

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H1_R2_H2_R3_H2_R1

def H1 : Prop := ∀ a : ℕ, 4 ≤ a → 1 < ordCompl[2] a → a = 4 → 5 ≤ a ∧ 3 ≤ (2 ^ a + 1) / (2 ^ (2 ^ a.factorization 2) + 1)
def H2 : Prop := ∀ a : ℕ, 4 ≤ a → 1 < ordCompl[2] a → a ≠ 4 → 5 ≤ a ∧ 3 ≤ (2 ^ a + 1) / (2 ^ (2 ^ a.factorization 2) + 1)
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H1_R2_H2_R3.H2 := by
  intro hA hB a
  intro h1
  intro h2
  by_cases h : a = 4
  · exact hA a h1 h2 h
  · exact hB a h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H1_R2_H2_R3_H2_R1
