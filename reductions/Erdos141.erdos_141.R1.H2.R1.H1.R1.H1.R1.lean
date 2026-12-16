import OMAReductions.R_Erdos141_erdos_141_R1_H2_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos141_erdos_141_R1_H2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 11 ≤ k → k = 11 → ∀ B : ℕ, ∃ p : ℕ, B < p ∧ (∀ i < k, (p + i * k.factorial).Prime)
def H2 : Prop := ∀ k : ℕ, 11 ≤ k → k ≠ 11 → ∀ B : ℕ, ∃ p : ℕ, B < p ∧ (∀ i < k, (p + i * k.factorial).Prime)
theorem main : H1 → H2 → OMA.R_Erdos141_erdos_141_R1_H2_R1_H1_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 11
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Erdos141_erdos_141_R1_H2_R1_H1_R1_H1_R1
