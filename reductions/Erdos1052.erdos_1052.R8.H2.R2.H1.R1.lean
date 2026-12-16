import OMAReductions.R_Erdos1052_erdos_1052_R8_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R8_H2_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → 4 ≤ padicValNat 2 n → n = 1 → 5 ≤ n.primeFactors.card
def H2 : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → 4 ≤ padicValNat 2 n → n ≠ 1 → 5 ≤ n.primeFactors.card
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R8_H2_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R8_H2_R2_H1_R1
