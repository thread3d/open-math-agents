import OMAReductions.R_oeis_a002387_R1
import Mathlib

open Real

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002387_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → log ((k : ℝ) + 1 / 2) + eulerMascheroniConstant < (harmonic k : ℝ) ∧ (harmonic k : ℝ) < log ((k : ℝ) + 1 / 2) + eulerMascheroniConstant + 1 / (24 * (k : ℝ) ^ 2)
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → log ((k : ℝ) + 1 / 2) + eulerMascheroniConstant < (harmonic k : ℝ) ∧ (harmonic k : ℝ) < log ((k : ℝ) + 1 / 2) + eulerMascheroniConstant + 1 / (24 * (k : ℝ) ^ 2)
theorem main : H1 → H2 → OMA.R_oeis_a002387_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a002387_R1_H1_R1
