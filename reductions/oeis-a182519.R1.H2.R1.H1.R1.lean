import OMAReductions.R_oeis_a182519_R1_H2_R1
import Mathlib

open OMA.S_oeis_a182519 (prime)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a182519_R1_H2_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 17 ≤ x → x = 17 → (Nat.primeCounting x : ℝ) * (Real.log x - 6 / 5) ≤ x
def H2 : Prop := ∀ x : ℕ, 17 ≤ x → x ≠ 17 → (Nat.primeCounting x : ℝ) * (Real.log x - 6 / 5) ≤ x
theorem main : H1 → H2 → OMA.R_oeis_a182519_R1_H2_R1.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 17
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_oeis_a182519_R1_H2_R1_H1_R1
