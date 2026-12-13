import OMAReductions.R_mse_3358067_R1
import Mathlib

open Real Finset

/-! Split at the least admissible value. -/

namespace OMA.R_mse_3358067_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 200 < n → n = 201 → ¬ IsSquare (∏ j ∈ Finset.Icc 1 n, (j ^ 2 + 1))
def H2 : Prop := ∀ n : ℕ, 200 < n → n ≠ 201 → ¬ IsSquare (∏ j ∈ Finset.Icc 1 n, (j ^ 2 + 1))
theorem main : H1 → H2 → OMA.R_mse_3358067_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 201
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mse_3358067_R1_H2_R1
