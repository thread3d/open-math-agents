import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R3
import Mathlib

open Finset
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one prime_dvd_prime_pow facts)

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → (∀ p, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) → 10≤n.factorization 3 → 10≤n.factorization 2 → n = 1 → 35∣n
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → (∀ p, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) → 10≤n.factorization 3 → 10≤n.factorization 2 → n ≠ 1 → 35∣n
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R3.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H3_R3_H1_R1
