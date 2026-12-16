import OMAReductions.R_Erdos1020_erdos_1020_R1_H2_R1_H1_R1
import Mathlib

open Finset UV FinsetFamily
open Erdos1020

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → f (5 * k - 2) 3 k ≤ max ((3 * k - 1).choose 3) ((5 * k - 2).choose 3 - (5 * k - 2 - k + 1).choose 3)
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → f (5 * k - 2) 3 k ≤ max ((3 * k - 1).choose 3) ((5 * k - 2).choose 3 - (5 * k - 2 - k + 1).choose 3)
theorem main : H1 → H2 → OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H1_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H1_R1_H1_R1
