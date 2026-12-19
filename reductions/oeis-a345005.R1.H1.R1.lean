import OMAReductions.R_oeis_a345005_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a345005_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 45 ≤ k → k % 12 = 1 → ¬ Squarefree k → k = 49 → ArithmeticFunction.sigma 1 k ≠ 2 * k
def H2 : Prop := ∀ k : ℕ, 45 ≤ k → k % 12 = 1 → ¬ Squarefree k → k ≠ 49 → ArithmeticFunction.sigma 1 k ≠ 2 * k
theorem main : H1 → H2 → OMA.R_oeis_a345005_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  by_cases h : k = 49
  · exact hA k h1 h2 h3 h
  · exact hB k h1 h2 h3 h
end OMA.R_oeis_a345005_R1_H1_R1
