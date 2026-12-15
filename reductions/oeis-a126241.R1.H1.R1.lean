import OMAReductions.R_oeis_a126241_R1
import Mathlib

open OMA.S_oeis_a126241

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a126241_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → n = 2 → (∀ d : ℕ, (IsDropTime n d → 3 ^ oddSteps n d < 2 ^ d) ∧ (IsCoefTime n d → 1 ≤ d ∧ ∀ e, 1 ≤ e → e < d → n ≤ T^[e] n))
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → n ≠ 2 → (∀ d : ℕ, (IsDropTime n d → 3 ^ oddSteps n d < 2 ^ d) ∧ (IsCoefTime n d → 1 ≤ d ∧ ∀ e, 1 ≤ e → e < d → n ≤ T^[e] n))
theorem main : H1 → H2 → OMA.R_oeis_a126241_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a126241_R1_H1_R1
