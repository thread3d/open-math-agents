import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R3_H3_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R3_H3_R2_H2_R1_H1_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 100 ≤ q → q % 8 = 1 → q = 1 → ∃ j p : ℕ, p.Prime ∧ p ∣ (4 ^ (q ^ j) + 1) / 5 ∧ p % 12 ≠ 1
def H2 : Prop := ∀ q : ℕ, q.Prime → 100 ≤ q → q % 8 = 1 → q ≠ 1 → ∃ j p : ℕ, p.Prime ∧ p ∣ (4 ^ (q ^ j) + 1) / 5 ∧ p % 12 ≠ 1
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R3_H3_R2_H2_R1.H1 := by
  intro hA hB q
  intro h1
  intro h2
  intro h3
  by_cases h : q = 1
  · exact hA q h1 h2 h3 h
  · exact hB q h1 h2 h3 h
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H2_R3_H3_R2_H2_R1_H1_R1
