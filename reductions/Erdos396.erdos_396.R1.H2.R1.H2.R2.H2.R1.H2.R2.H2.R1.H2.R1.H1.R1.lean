import OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H2_R1_H2_R1
import Mathlib

open Finset
open scoped Classical

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ Y : ℕ, 2 ≤ Y → Y = 2 → (∑ p ∈ (Icc 1 Y).filter (fun p : ℕ => p.Prime ∧ Y < 2*p^3), (1:ℝ)/p) ≤ 6
def H2 : Prop := ∀ Y : ℕ, 2 ≤ Y → Y ≠ 2 → (∑ p ∈ (Icc 1 Y).filter (fun p : ℕ => p.Prime ∧ Y < 2*p^3), (1:ℝ)/p) ≤ 6
theorem main : H1 → H2 → OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H2_R1_H2_R1.H1 := by
  intro hA hB Y
  intro h1
  by_cases h : Y = 2
  · exact hA Y h1 h
  · exact hB Y h1 h
end OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H2_R1_H2_R1_H1_R1
