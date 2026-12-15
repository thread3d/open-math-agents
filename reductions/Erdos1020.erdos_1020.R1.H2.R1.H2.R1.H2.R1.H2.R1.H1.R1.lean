import OMAReductions.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 15 < n → n < 23 → n = 16 → Erdos1020.f n 5 3 ≤ max ((14 : ℕ).choose 5) (n.choose 5 - (n - 2).choose 5)
def H2 : Prop := ∀ n : ℕ, 15 < n → n < 23 → n ≠ 16 → Erdos1020.f n 5 3 ≤ max ((14 : ℕ).choose 5) (n.choose 5 - (n - 2).choose 5)
theorem main : H1 → H2 → OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 16
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos1020_erdos_1020_R1_H2_R1_H2_R1_H2_R1_H2_R1_H1_R1
