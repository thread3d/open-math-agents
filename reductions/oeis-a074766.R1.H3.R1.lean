import OMAReductions.R_oeis_a074766_R1
import Mathlib

open OMA.S_oeis_a074766 Real

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a074766_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 39017 ≤ k → k = 39017 → (prime k : ℝ) ≤ (k : ℝ) * (log (k : ℝ) + log (log (k : ℝ)) - 0.9484)
def H2 : Prop := ∀ k : ℕ, 39017 ≤ k → k ≠ 39017 → (prime k : ℝ) ≤ (k : ℝ) * (log (k : ℝ) + log (log (k : ℝ)) - 0.9484)
theorem main : H1 → H2 → OMA.R_oeis_a074766_R1.H3 := by
  intro hA hB k
  intro h1
  by_cases h : k = 39017
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a074766_R1_H3_R1
