import OMAReductions.R_oeis_a220095_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a220095_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, (0 < k ∧ ¬ ∃ p : ℕ, p.Prime ∧ (k : ℝ) - Real.sqrt k < p ∧ (p : ℝ) < k) → k = 1 → (k = 1 ∨ k = 2 ∨ k = 11 ∨ k = 29 ∨ k = 125 ∨ k = 126 ∨ k = 127)
def H2 : Prop := ∀ k : ℕ, (0 < k ∧ ¬ ∃ p : ℕ, p.Prime ∧ (k : ℝ) - Real.sqrt k < p ∧ (p : ℝ) < k) → k ≠ 1 → (k = 1 ∨ k = 2 ∨ k = 11 ∨ k = 29 ∨ k = 125 ∨ k = 126 ∨ k = 127)
theorem main : H1 → H2 → OMA.R_oeis_a220095_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a220095_R1_H1_R1
