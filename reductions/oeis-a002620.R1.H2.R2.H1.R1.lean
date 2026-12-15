import OMAReductions.R_oeis_a002620_R1_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002620_R1_H2_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → m = 1 → 0 < ∑ n ∈ Finset.Ioo (m * m + m) ((m + 1) * (m + 1)), ArithmeticFunction.vonMangoldt n
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → m ≠ 1 → 0 < ∑ n ∈ Finset.Ioo (m * m + m) ((m + 1) * (m + 1)), ArithmeticFunction.vonMangoldt n
theorem main : H1 → H2 → OMA.R_oeis_a002620_R1_H2_R2.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a002620_R1_H2_R2_H1_R1
