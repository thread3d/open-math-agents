import OMAReductions.R_Erdos1052_erdos_1052_R2_H2_R3_H1_R3_H2_R2_H1_R1
import Mathlib

open scoped Classical BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R2_H2_R3_H1_R3_H2_R2_H1_R1_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 3 < q → ordCompl[2] (1 + q) = 1 → q = 4 → 3 ≤ (1 + q).factorization 2 ∧ Nat.Prime ((1 + q).factorization 2)
def H2 : Prop := ∀ q : ℕ, q.Prime → 3 < q → ordCompl[2] (1 + q) = 1 → q ≠ 4 → 3 ≤ (1 + q).factorization 2 ∧ Nat.Prime ((1 + q).factorization 2)
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R2_H2_R3_H1_R3_H2_R2_H1_R1.H1 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  by_cases h : q = 4
  · exact hA q h1 h2 h3 h
  · exact hB q h1 h2 h3 h
end OMA.R_Erdos1052_erdos_1052_R2_H2_R3_H1_R3_H2_R2_H1_R1_H1_R1
