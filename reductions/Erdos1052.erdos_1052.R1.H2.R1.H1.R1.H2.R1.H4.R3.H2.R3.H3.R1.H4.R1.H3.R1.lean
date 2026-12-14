import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R3_H2_R3_H3_R1_H4_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R3_H2_R3_H3_R1_H4_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n = 6 → 6 ≤ n
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n ≠ 6 → 6 ≤ n
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R3_H2_R3_H3_R1_H4_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 6
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R3_H2_R3_H3_R1_H4_R1_H3_R1
