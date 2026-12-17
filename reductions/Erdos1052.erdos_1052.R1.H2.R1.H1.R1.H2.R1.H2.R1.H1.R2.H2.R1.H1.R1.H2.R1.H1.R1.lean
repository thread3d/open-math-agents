import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R2_H2_R1_H1_R1_H2_R1
import Mathlib

open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R2_H2_R1_H1_R1 (primitive_order_of_witness)

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R2_H2_R1_H1_R1_H2_R1_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 5000 < q → q % 24 = 17 → q ≤ 20000 → q = 1 → ∃ k x : ℕ, x % 3 = 2 ∧ x ∣ (2 ^ (2 * q ^ k) + 1) / 5
def H2 : Prop := ∀ q : ℕ, q.Prime → 5000 < q → q % 24 = 17 → q ≤ 20000 → q ≠ 1 → ∃ k x : ℕ, x % 3 = 2 ∧ x ∣ (2 ^ (2 * q ^ k) + 1) / 5
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R2_H2_R1_H1_R1_H2_R1.H1 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : q = 1
  · exact hA q h1 h2 h3 h4 h
  · exact hB q h1 h2 h3 h4 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R2_H2_R1_H1_R1_H2_R1_H1_R1
