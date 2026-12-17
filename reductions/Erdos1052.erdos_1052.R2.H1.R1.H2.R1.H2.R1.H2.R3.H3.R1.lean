import OMAReductions.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R1_H2_R1_H2_R3
import Mathlib

open scoped BigOperators
open OMA.R_Erdos1052_erdos_1052_R2
open OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R1

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R1_H2_R1_H2_R3_H3_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n = 1 → 1 ≤ n.factorization 2 ∧ 2 ^ n.factorization 2 + 1 ∣ n / 2 ^ n.factorization 2
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n ≠ 1 → 1 ≤ n.factorization 2 ∧ 2 ^ n.factorization 2 + 1 ∣ n / 2 ^ n.factorization 2
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R1_H2_R1_H2_R3.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R1_H2_R1_H2_R3_H3_R1
