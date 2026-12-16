import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R3_H1_R1

def H1 : Prop := ∀ d : ℕ, 3 < d → d = 1 → ∃ p : ℕ, p.Prime ∧ p ∣ 2 ^ d + 1 ∧ orderOf (2 : ZMod p) = 2 * d
def H2 : Prop := ∀ d : ℕ, 3 < d → d ≠ 1 → ∃ p : ℕ, p.Prime ∧ p ∣ 2 ^ d + 1 ∧ orderOf (2 : ZMod p) = 2 * d
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R3.H1 := by
  intro hA hB d
  intro h1
  by_cases h : d = 1
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R6_H3_R3_H1_R1
