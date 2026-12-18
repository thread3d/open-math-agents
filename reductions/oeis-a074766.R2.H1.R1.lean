import OMAReductions.R_oeis_a074766_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a074766_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 5393 ≤ m → m = 5393 → (m : ℝ) / (Real.log m - 1) ≤ (Nat.primeCounting m : ℝ)
def H2 : Prop := ∀ m : ℕ, 5393 ≤ m → m ≠ 5393 → (m : ℝ) / (Real.log m - 1) ≤ (Nat.primeCounting m : ℝ)
theorem main : H1 → H2 → OMA.R_oeis_a074766_R2.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 5393
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a074766_R2_H1_R1
