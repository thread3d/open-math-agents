import OMAReductions.R_Erdos389_erdos_389_R1_H1_R2_H3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos389_erdos_389_R1_H1_R2_H3_R1_H1_R1

def H1 : Prop := ∀ a : ℕ, 10 ≤ a → a = 10 → ∃ N : ℕ, a ≤ N ∧ Nat.descFactorial (2 * N) (a - 1) ∣ Nat.factorial (a - 1) * Nat.centralBinom N
def H2 : Prop := ∀ a : ℕ, 10 ≤ a → a ≠ 10 → ∃ N : ℕ, a ≤ N ∧ Nat.descFactorial (2 * N) (a - 1) ∣ Nat.factorial (a - 1) * Nat.centralBinom N
theorem main : H1 → H2 → OMA.R_Erdos389_erdos_389_R1_H1_R2_H3_R1.H1 := by
  intro hA hB a
  intro h1
  by_cases h : a = 10
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_Erdos389_erdos_389_R1_H1_R2_H3_R1_H1_R1
