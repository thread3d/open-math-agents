import OMAReductions.R_oeis_a077510_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a077510_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 17 ≤ k → k = 17 → (k : ℝ) / (3 * Real.log (k : ℝ)) ≤ (Nat.primeCounting k : ℝ)
def H2 : Prop := ∀ k : ℕ, 17 ≤ k → k ≠ 17 → (k : ℝ) / (3 * Real.log (k : ℝ)) ≤ (Nat.primeCounting k : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a077510_R2.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 17
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a077510_R2_H1_R1
