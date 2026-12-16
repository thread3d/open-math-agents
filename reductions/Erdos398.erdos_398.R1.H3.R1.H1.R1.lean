import OMAReductions.R_Erdos398_erdos_398_R1_H3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos398_erdos_398_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 128 ≤ n → n < 10000 → n = 128 → ∀ x : ℕ, n.factorial / 4 ≠ x * (x + 1)
def H2 : Prop := ∀ n : ℕ, 128 ≤ n → n < 10000 → n ≠ 128 → ∀ x : ℕ, n.factorial / 4 ≠ x * (x + 1)
theorem main : H1 → H2 → OMA.R_Erdos398_erdos_398_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 128
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Erdos398_erdos_398_R1_H3_R1_H1_R1
