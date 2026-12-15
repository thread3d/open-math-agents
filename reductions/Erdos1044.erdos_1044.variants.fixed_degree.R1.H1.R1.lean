import OMAReductions.R_Erdos1044_erdos_1044_variants_fixed_degree_R1
import Mathlib

open Polynomial ENNReal Erdos1044

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1044_erdos_1044_variants_fixed_degree_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → maxBoundaryLength (X ^ n - 1) ∈ {L : ℝ≥0∞ | ∃ f : ℂ[X], IsAdmissible f ∧ f.natDegree = n ∧ maxBoundaryLength f = L}
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → maxBoundaryLength (X ^ n - 1) ∈ {L : ℝ≥0∞ | ∃ f : ℂ[X], IsAdmissible f ∧ f.natDegree = n ∧ maxBoundaryLength f = L}
theorem main : H1 → H2 → OMA.R_Erdos1044_erdos_1044_variants_fixed_degree_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1044_erdos_1044_variants_fixed_degree_R1_H1_R1
