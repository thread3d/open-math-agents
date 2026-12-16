import OMAReductions.R_Erdos1052_erdos_1052_R5
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Erdos1052_erdos_1052_R5_H1_R1

def H1 : Prop := ∀ a : ℕ, 4 ≤ a → a = 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ a + 1 ∧ q % (2 * a) = 1
def H2 : Prop := ∀ a : ℕ, 4 ≤ a → a ≠ 1 → ∃ q : ℕ, q.Prime ∧ q ∣ 2 ^ a + 1 ∧ q % (2 * a) = 1
theorem main : H1 → H2 → OMA.R_Erdos1052_erdos_1052_R5.H1 := by
  intro hA hB a
  intro h1
  by_cases h : a = 1
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_Erdos1052_erdos_1052_R5_H1_R1
