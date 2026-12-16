import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H2_R1_H2_R3_H1_R2_H2_R1_H1_R1
import Mathlib

open Finset
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (prod_eq_two_mul two_dvd_of_isUnitaryPerfect)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1 (simple_of_unique_repeated)

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H2_R1_H2_R3_H1_R2_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 5<q → q = 1 → ∀ i : ℕ, ∃ p : ℕ, p.Prime ∧ p ∣ 4^(q^(i+1))+1 ∧ orderOf (-4:ZMod p)=q^(i+1)
def H2 : Prop := ∀ q : ℕ, q.Prime → 5<q → q ≠ 1 → ∀ i : ℕ, ∃ p : ℕ, p.Prime ∧ p ∣ 4^(q^(i+1))+1 ∧ orderOf (-4:ZMod p)=q^(i+1)
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H2_R1_H2_R3_H1_R2_H2_R1_H1_R1.H1 := by
  intro hA hB q
  intro h1
  intro h2
  by_cases h : q = 1
  · exact hA q h1 h2 h
  · exact hB q h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H2_R1_H2_R3_H1_R2_H2_R1_H1_R1_H1_R1
