import OMAReductions.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1
import Mathlib

open Erdos382

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 13 ≤ k → k ≤ 15 → k = 13 → ∃ u v : ℕ, LargestPrimeRepeated u v ∧ k ≤ v - u
def H2 : Prop := ∀ k : ℕ, 13 ≤ k → k ≤ 15 → k ≠ 13 → ∃ u v : ℕ, LargestPrimeRepeated u v ∧ k ≤ v - u
theorem main : H1 → H2 → OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 13
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1_H2_R1_H1_R1
