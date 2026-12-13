import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R1_H1_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R1_H1_R2_H1_R1

def H1 : Prop := ∀ b : ℕ, 3 < b → b = 1 → ∃ p ∈ (2 ^ b + 1).primeFactors, b < p
def H2 : Prop := ∀ b : ℕ, 3 < b → b ≠ 1 → ∃ p ∈ (2 ^ b + 1).primeFactors, b < p
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R1_H1_R2.H1 := by
  intro hA hB b
  intro h1
  by_cases h : b = 1
  · exact hA b h1 h
  · exact hB b h1 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R1_H1_R2_H1_R1
