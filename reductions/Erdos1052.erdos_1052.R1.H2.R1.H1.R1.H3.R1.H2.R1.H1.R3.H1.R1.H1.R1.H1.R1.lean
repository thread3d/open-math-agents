import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H3_R1_H2_R1_H1_R3_H1_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H3_R1_H2_R1_H1_R3_H1_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n = 1 → 0 < n ∧ ∏ p ∈ n.primeFactors, (p ^ n.factorization p + 1) = 2 * n
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n ≠ 1 → 0 < n ∧ ∏ p ∈ n.primeFactors, (p ^ n.factorization p + 1) = 2 * n
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H3_R1_H2_R1_H1_R3_H1_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H3_R1_H2_R1_H1_R3_H1_R1_H1_R1_H1_R1
