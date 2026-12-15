import OMAReductions.R_Erdos1204_erdos_1204_variants_A_lower_R1
import Mathlib

open Erdos1204 Filter Asymptotics
open scoped Classical BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1204_erdos_1204_variants_A_lower_R1_H2_R1

def H1 : Prop := ∀ z : ℕ, 1 ≤ z → z = 1 → Real.log ((z : ℝ) + 1) ≤ ∑ d ∈ (Finset.Icc 1 z).filter Squarefree, (1 : ℝ) / d.totient
def H2 : Prop := ∀ z : ℕ, 1 ≤ z → z ≠ 1 → Real.log ((z : ℝ) + 1) ≤ ∑ d ∈ (Finset.Icc 1 z).filter Squarefree, (1 : ℝ) / d.totient
theorem main : H1 → H2 → OMA.R_Erdos1204_erdos_1204_variants_A_lower_R1.H2 := by
  intro hA hB z
  intro h1
  by_cases h : z = 1
  · exact hA z h1 h
  · exact hB z h1 h
end OMA.R_Erdos1204_erdos_1204_variants_A_lower_R1_H2_R1
