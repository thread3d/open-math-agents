import OMAReductions.R_oeis_a240568_R1_H1_R1
import Mathlib

open OMA.S_oeis_a240568

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a240568_R1_H1_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 8602 ≤ k → k < 50000 → k = 8602 → (OMA.S_oeis_a240568.prime k : ℝ) ≤ k * (Real.log k + Real.log (Real.log k) - 9385 / 10000)
def H2 : Prop := ∀ k : ℕ, 8602 ≤ k → k < 50000 → k ≠ 8602 → (OMA.S_oeis_a240568.prime k : ℝ) ≤ k * (Real.log k + Real.log (Real.log k) - 9385 / 10000)
theorem main : H1 → H2 → OMA.R_oeis_a240568_R1_H1_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 8602
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a240568_R1_H1_R1_H1_R1
