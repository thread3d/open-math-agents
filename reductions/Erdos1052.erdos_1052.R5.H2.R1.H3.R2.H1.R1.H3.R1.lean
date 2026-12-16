import OMAReductions.R_Erdos1052_erdos_1052_R5_H2_R1_H3_R2_H1_R1
import Mathlib

open Polynomial

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R5_H2_R1_H3_R2_H1_R1_H3_R1

def H1 : Prop := ∀ a : ℕ, 0 < a → a = 1 → ((cyclotomic (2 * a) ℤ).eval 2).natAbs ∣ 2 ^ a + 1
def H2 : Prop := ∀ a : ℕ, 0 < a → a ≠ 1 → ((cyclotomic (2 * a) ℤ).eval 2).natAbs ∣ 2 ^ a + 1
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R5_H2_R1_H3_R2_H1_R1.H3 := by
  intro hA hB a
  intro h1
  by_cases h : a = 1
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_Erdos1052_erdos_1052_R5_H2_R1_H3_R2_H1_R1_H3_R1
