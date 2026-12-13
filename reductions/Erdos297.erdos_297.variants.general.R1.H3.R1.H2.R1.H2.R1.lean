import OMAReductions.R_Erdos297_erdos_297_variants_general_R1_H3_R1_H2_R1
import Mathlib

open Finset Filter
open scoped Topology

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos297_erdos_297_variants_general_R1_H3_R1_H2_R1_H2_R1

def H1 : Prop := ∀ j : ℕ, 0 < j → j = 1 → ∃ S : Finset ℕ, (∀ n ∈ S, 0 < n) ∧ (∑ n ∈ S, (1:ℚ)/n) = j
def H2 : Prop := ∀ j : ℕ, 0 < j → j ≠ 1 → ∃ S : Finset ℕ, (∀ n ∈ S, 0 < n) ∧ (∑ n ∈ S, (1:ℚ)/n) = j
theorem main : H1 → H2 → OMA.R_Erdos297_erdos_297_variants_general_R1_H3_R1_H2_R1.H2 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_Erdos297_erdos_297_variants_general_R1_H3_R1_H2_R1_H2_R1
