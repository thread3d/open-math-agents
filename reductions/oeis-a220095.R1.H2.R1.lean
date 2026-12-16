import OMAReductions.R_oeis_a220095_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a220095_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, (k = 1 ∨ k = 2 ∨ k = 11 ∨ k = 29 ∨ k = 125 ∨ k = 126 ∨ k = 127) → k = 1 → (0 < k ∧ ¬ ∃ p : ℕ, p.Prime ∧ (k : ℝ) - Real.sqrt k < p ∧ (p : ℝ) < k)
def H2 : Prop := ∀ k : ℕ, (k = 1 ∨ k = 2 ∨ k = 11 ∨ k = 29 ∨ k = 125 ∨ k = 126 ∨ k = 127) → k ≠ 1 → (0 < k ∧ ¬ ∃ p : ℕ, p.Prime ∧ (k : ℝ) - Real.sqrt k < p ∧ (p : ℝ) < k)
theorem main : H1 → H2 → OMA.R_oeis_a220095_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a220095_R1_H2_R1
