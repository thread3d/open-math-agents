import OMAReductions.R_Erdos1052_erdos_1052_R6_H2_R3_H2_R2_H3_R1
import Mathlib

open scoped BigOperators
open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R6_H2_R3_H2_R2_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → 5 ≤ n.primeFactors.card → n = 1 → 6 ≤ padicValNat 2 n
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → 5 ≤ n.primeFactors.card → n ≠ 1 → 6 ≤ padicValNat 2 n
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R6_H2_R3_H2_R2_H3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R6_H2_R3_H2_R2_H3_R1_H1_R1
