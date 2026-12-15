import OMAReductions.R_oeis_a366274_R1_H1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a366274_R1_H1_R1_H2_R1_H2_R1

def H1 : Prop := ∀ x : ℕ, 88784 ≤ x → x = 88784 → (x : ℝ) * ((Real.log x) ^ 2 + Real.log x + 2) ≤ (Nat.primeCounting x : ℝ) * (Real.log x) ^ 3
def H2 : Prop := ∀ x : ℕ, 88784 ≤ x → x ≠ 88784 → (x : ℝ) * ((Real.log x) ^ 2 + Real.log x + 2) ≤ (Nat.primeCounting x : ℝ) * (Real.log x) ^ 3
theorem main : H1 → H2 → OMA.R_oeis_a366274_R1_H1_R1_H2_R1.H2 := by
  intro hA hB x
  intro h1
  by_cases h : x = 88784
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_oeis_a366274_R1_H1_R1_H2_R1_H2_R1
