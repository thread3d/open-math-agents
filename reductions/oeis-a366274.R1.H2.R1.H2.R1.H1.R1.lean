import OMAReductions.R_oeis_a366274_R1_H2_R1_H2_R1
import Mathlib

open Real Nat

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a366274_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, Even x → 599 ≤ x → x < 178482302 → x = 600 → (Nat.primeCounting x : ℝ) ≤ (x : ℝ) / Real.log x * (1 + 3 / (2 * Real.log x))
def H2 : Prop := ∀ x : ℕ, Even x → 599 ≤ x → x < 178482302 → x ≠ 600 → (Nat.primeCounting x : ℝ) ≤ (x : ℝ) / Real.log x * (1 + 3 / (2 * Real.log x))
theorem main : H1 → H2 → OMA.R_oeis_a366274_R1_H2_R1_H2_R1.H1 := by
  intro hA hB x
  intro h1
  intro h2
  intro h3
  by_cases h : x = 600
  · exact hA x h1 h2 h3 h
  · exact hB x h1 h2 h3 h
end OMA.R_oeis_a366274_R1_H2_R1_H2_R1_H1_R1
