import OMAReductions.R_Erdos1052_erdos_1052_R7_H2_R1
import Mathlib

open scoped BigOperators
open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R7_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → 5 ≤ n.primeFactors.card → ¬ 3 ∣ n → n = 1 → 50 ≤ padicValNat 2 n
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → 5 ≤ n.primeFactors.card → ¬ 3 ∣ n → n ≠ 1 → 50 ≤ padicValNat 2 n
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R7_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_Erdos1052_erdos_1052_R7_H2_R1_H1_R1
