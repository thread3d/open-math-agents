import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R2_H3_R1_H4_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R2_H3_R1_H4_R3_H1_R1

def H1 : Prop := ∀ a : ℕ, 4 ≤ a → 4 ∣ a → a = 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ a + 1 ∧ orderOf (2 : ZMod q) = 2 * a ∧ 2 * a ∣ q - 1
def H2 : Prop := ∀ a : ℕ, 4 ≤ a → 4 ∣ a → a ≠ 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ a + 1 ∧ orderOf (2 : ZMod q) = 2 * a ∧ 2 * a ∣ q - 1
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R2_H3_R1_H4_R3.H1 := by
  intro hA hB a
  intro h1
  intro h2
  by_cases h : a = 1
  · exact hA a h1 h2 h
  · exact hB a h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R2_H3_R1_H4_R3_H1_R1
