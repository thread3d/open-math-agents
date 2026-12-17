import OMAReductions.R_Erdos1052_erdos_1052_R11_H2_R3_H3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R11_H2_R3_H3_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → (∏ p ∈ n.primeFactors, (p ^ n.factorization p + 1)) = 2 * n → n = 1 → n.primeFactors.card ≤ padicValNat 2 n + 2
def H2 : Prop := ∀ n : ℕ, 0 < n → (∏ p ∈ n.primeFactors, (p ^ n.factorization p + 1)) = 2 * n → n ≠ 1 → n.primeFactors.card ≤ padicValNat 2 n + 2
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R11_H2_R3_H3_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R11_H2_R3_H3_R1_H2_R1
