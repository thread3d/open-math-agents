import OMAReductions.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H3_R1_H1_R1
import Mathlib

open Polynomial MeasureTheory Set Finset
open scoped ENNReal

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H3_R1_H1_R1_H4_R1

def H1 : Prop := ∀ n : ℕ, 5 ≤ n → n ≤ 7 → n = 5 → Erdos114.lemniscateLength (X ^ n - 1) ≠ ⊤ ∧ (2 * Real.pi - 2 * Real.pi * Real.Gamma (-(1 / (n : ℝ))) / Real.Gamma ((1 - 1 / (n : ℝ)) / 2) ^ 2) - (Erdos114.lemniscateLength (X ^ n - 1)).toReal < if n = 5 then (7101 / 10000 : ℝ) else if n = 6 then 7187 / 10000 else 7239 / 10000
def H2 : Prop := ∀ n : ℕ, 5 ≤ n → n ≤ 7 → n ≠ 5 → Erdos114.lemniscateLength (X ^ n - 1) ≠ ⊤ ∧ (2 * Real.pi - 2 * Real.pi * Real.Gamma (-(1 / (n : ℝ))) / Real.Gamma ((1 - 1 / (n : ℝ)) / 2) ^ 2) - (Erdos114.lemniscateLength (X ^ n - 1)).toReal < if n = 5 then (7101 / 10000 : ℝ) else if n = 6 then 7187 / 10000 else 7239 / 10000
theorem main : H1 → H2 → OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H3_R1_H1_R1.H4 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H3_R1_H1_R1_H4_R1
