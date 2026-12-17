import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R3_H1_R2
import Mathlib

open Finset
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts exists_prime_mod3)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1 (setup hK5)

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R3_H1_R2_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 420<q → q≤5200 → q = 1 → ∃ j x y : ℕ, 0<j ∧ j≤58 ∧ x%3=2 ∧ y%3=2 ∧ ¬5∣x ∧ ¬5∣y ∧ x*y∣2^(2*q^j)+1
def H2 : Prop := ∀ q : ℕ, q.Prime → 420<q → q≤5200 → q ≠ 1 → ∃ j x y : ℕ, 0<j ∧ j≤58 ∧ x%3=2 ∧ y%3=2 ∧ ¬5∣x ∧ ¬5∣y ∧ x*y∣2^(2*q^j)+1
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R3_H1_R2.H1 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  by_cases h : q = 1
  · exact hA q h1 h2 h3 h
  · exact hB q h1 h2 h3 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R1_H1_R3_H1_R2_H1_R1
