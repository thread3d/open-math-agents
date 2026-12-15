import OMAReductions.R_oeis_a240886_R1
import Mathlib

open Finset OMA.S_oeis_a240886

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a240886_R1_H3_R1

def H1 : Prop := ∀ number : ℕ, 60184 ≤ number → number = 60184 → (number.primeCounting : ℝ)*(Real.log (number : ℝ)-11/10) ≤ (number : ℝ)
def H2 : Prop := ∀ number : ℕ, 60184 ≤ number → number ≠ 60184 → (number.primeCounting : ℝ)*(Real.log (number : ℝ)-11/10) ≤ (number : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a240886_R1.H3 := by
  intro hA hB number
  intro h1
  by_cases h : number = 60184
  · exact hA number h1 h
  · exact hB number h1 h
end OMA.R_oeis_a240886_R1_H3_R1
