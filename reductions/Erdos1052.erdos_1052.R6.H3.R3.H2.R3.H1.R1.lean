import OMAReductions.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R3
import Mathlib

open OMA.R_Erdos1052_erdos_1052_R6_H3_R3

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R3_H1_R1

def H1 : Prop := ∀ a : ℕ, 0 < a → 4 ∣ a → a = 1 → ∃ q ∈ (1 + 2 ^ a).primeFactors, q % 24 = 17 ∧ Odd ((1 + 2 ^ a).factorization q)
def H2 : Prop := ∀ a : ℕ, 0 < a → 4 ∣ a → a ≠ 1 → ∃ q ∈ (1 + 2 ^ a).primeFactors, q % 24 = 17 ∧ Odd ((1 + 2 ^ a).factorization q)
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R3.H1 := by
  intro hA hB a
  intro h1
  intro h2
  by_cases h : a = 1
  · exact hA a h1 h2 h
  · exact hB a h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R6_H3_R3_H2_R3_H1_R1
