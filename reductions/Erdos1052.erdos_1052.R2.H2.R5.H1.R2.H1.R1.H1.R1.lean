import OMAReductions.R_Erdos1052_erdos_1052_R2_H2_R5_H1_R2_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R2_H2_R5_H1_R2_H1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 3 < p → p = 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ p + 1 ∧ orderOf (-2 : ZMod q) = p
def H2 : Prop := ∀ p : ℕ, p.Prime → 3 < p → p ≠ 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ p + 1 ∧ orderOf (-2 : ZMod q) = p
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R2_H2_R5_H1_R2_H1_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 1
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_Erdos1052_erdos_1052_R2_H2_R5_H1_R2_H1_R1_H1_R1
