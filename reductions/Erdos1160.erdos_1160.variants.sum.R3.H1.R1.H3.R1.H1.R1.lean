import OMAReductions.R_Erdos1160_erdos_1160_variants_sum_R3_H1_R1_H3_R1
import Mathlib

open Erdos1160

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1160_erdos_1160_variants_sum_R3_H1_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → g n ≤ n ^ (75 * n.primeFactors.sup n.factorization + 16) * ∏ p ∈ n.primeFactors, g (p ^ n.factorization p)
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → g n ≤ n ^ (75 * n.primeFactors.sup n.factorization + 16) * ∏ p ∈ n.primeFactors, g (p ^ n.factorization p)
theorem main : H1 → H2 → OMA.R_Erdos1160_erdos_1160_variants_sum_R3_H1_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos1160_erdos_1160_variants_sum_R3_H1_R1_H3_R1_H1_R1
