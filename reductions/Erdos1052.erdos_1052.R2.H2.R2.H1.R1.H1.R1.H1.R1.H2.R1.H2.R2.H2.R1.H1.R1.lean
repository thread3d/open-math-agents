import OMAReductions.R_Erdos1052_erdos_1052_R2_H2_R2_H1_R1_H1_R1_H1_R1_H2_R1_H2_R2_H2_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R2_H2_R2_H1_R1_H1_R1_H1_R1_H2_R1_H2_R2_H2_R1_H1_R1

def H1 : Prop := ∀ s : ℕ, 0 < s → s = 1 → (∑ p ∈ s.primeFactors,s.factorization p) ≤ (2^s-1).primeFactors.card
def H2 : Prop := ∀ s : ℕ, 0 < s → s ≠ 1 → (∑ p ∈ s.primeFactors,s.factorization p) ≤ (2^s-1).primeFactors.card
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R2_H2_R2_H1_R1_H1_R1_H1_R1_H2_R1_H2_R2_H2_R1.H1 := by
  intro hA hB s
  intro h1
  by_cases h : s = 1
  · exact hA s h1 h
  · exact hB s h1 h
end OMA.R_Erdos1052_erdos_1052_R2_H2_R2_H1_R1_H1_R1_H1_R1_H2_R1_H2_R2_H2_R1_H1_R1
