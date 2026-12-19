import OMAReductions.R_Erdos114_erdos_114_R1_H2_R1_H1_R1
import Mathlib

open Polynomial Complex MeasureTheory Filter Set Metric
open scoped Topology ENNReal

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos114_erdos_114_R1_H2_R1_H1_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → ENNReal.ofReal (2 * Real.pi - 2 * Real.pi * Real.Gamma (-(n : ℝ)⁻¹) / (Real.Gamma ((1 - (n : ℝ)⁻¹) / 2)) ^ 2) ≤ Erdos114.lemniscateLength (X ^ n - 1) + ENNReal.ofReal (2 * Real.pi - 8 * Real.log 2)
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → ENNReal.ofReal (2 * Real.pi - 2 * Real.pi * Real.Gamma (-(n : ℝ)⁻¹) / (Real.Gamma ((1 - (n : ℝ)⁻¹) / 2)) ^ 2) ≤ Erdos114.lemniscateLength (X ^ n - 1) + ENNReal.ofReal (2 * Real.pi - 8 * Real.log 2)
theorem main : H1 → H2 → OMA.R_Erdos114_erdos_114_R1_H2_R1_H1_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos114_erdos_114_R1_H2_R1_H1_R1_H3_R1
