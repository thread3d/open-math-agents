import OMAReductions.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H3_R1
import Mathlib

open Polynomial MeasureTheory Filter Metric Set
open scoped ENNReal Topology ComplexConjugate

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H3_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → ENNReal.ofReal (2 ^ (1 / (n : ℝ)) * Real.sqrt Real.pi * Real.Gamma (1 / (2 * (n : ℝ))) / Real.Gamma ((1 + 1 / (n : ℝ)) / 2)) ≤ Erdos114.lemniscateLength (X ^ n - 1)
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → ENNReal.ofReal (2 ^ (1 / (n : ℝ)) * Real.sqrt Real.pi * Real.Gamma (1 / (2 * (n : ℝ))) / Real.Gamma ((1 + 1 / (n : ℝ)) / 2)) ≤ Erdos114.lemniscateLength (X ^ n - 1)
theorem main : H1 → H2 → OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H3_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H3_R1_H2_R1
