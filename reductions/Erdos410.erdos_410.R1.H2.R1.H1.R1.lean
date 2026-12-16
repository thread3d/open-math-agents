import OMAReductions.R_Erdos410_erdos_410_R1_H2_R1
import Mathlib

open ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos410_erdos_410_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → ∀ B N : ℕ, ∃ a : ℕ, N ≤ a ∧ B ^ a * (sigma 1)^[a] n ≤ (sigma 1)^[2 * a] n
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → ∀ B N : ℕ, ∃ a : ℕ, N ≤ a ∧ B ^ a * (sigma 1)^[a] n ≤ (sigma 1)^[2 * a] n
theorem main : H1 → H2 → OMA.R_Erdos410_erdos_410_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_Erdos410_erdos_410_R1_H2_R1_H1_R1
