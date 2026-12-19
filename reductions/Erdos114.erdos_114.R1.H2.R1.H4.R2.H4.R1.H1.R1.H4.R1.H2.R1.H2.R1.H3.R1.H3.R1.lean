import OMAReductions.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H1_R1_H4_R1_H2_R1_H2_R1_H3_R1
import Mathlib

open Polynomial MeasureTheory Filter Metric Set
open scoped ENNReal Topology BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H1_R1_H4_R1_H2_R1_H2_R1_H3_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 8 ≤ n → n ≤ 10 → n = 8 → (if n = 8 then (1589/1000:ℝ) else if n = 9 then 61/40 else 729/500)*((1-(n:ℝ)⁻¹)/2)^2 ≤ (∑ k ∈ Finset.range (if n = 10 then 3 else 8), ((ascPochhammer ℝ (k+1)).eval (-((1-(n:ℝ)⁻¹)/2)) / ((k+1).factorial:ℝ))^2) + ((1-(n:ℝ)⁻¹)/2)^2/(if n = 8 then (21263/10000:ℝ) else if n = 9 then 2443/1000 else 2759/1000)
def H2 : Prop := ∀ n : ℕ, 8 ≤ n → n ≤ 10 → n ≠ 8 → (if n = 8 then (1589/1000:ℝ) else if n = 9 then 61/40 else 729/500)*((1-(n:ℝ)⁻¹)/2)^2 ≤ (∑ k ∈ Finset.range (if n = 10 then 3 else 8), ((ascPochhammer ℝ (k+1)).eval (-((1-(n:ℝ)⁻¹)/2)) / ((k+1).factorial:ℝ))^2) + ((1-(n:ℝ)⁻¹)/2)^2/(if n = 8 then (21263/10000:ℝ) else if n = 9 then 2443/1000 else 2759/1000)
theorem main : H1 → H2 → OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H1_R1_H4_R1_H2_R1_H2_R1_H3_R1.H3 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 8
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos114_erdos_114_R1_H2_R1_H4_R2_H4_R1_H1_R1_H4_R1_H2_R1_H2_R1_H3_R1_H3_R1
