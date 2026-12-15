import OMAReductions.R_oeis_a087942_R1_H2_R1
import Mathlib

open ArithmeticFunction
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a087942_R1_H2_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 10 ^ 12 ≤ m → m = 1000000000000 → 2 * (((Finset.range (m + 1)).filter (fun a => IsPrimePow a ∧ ¬ a.Prime)).card : ℝ) * Real.log (m : ℝ) ^ 2 < (m : ℝ) / 2
def H2 : Prop := ∀ m : ℕ, 10 ^ 12 ≤ m → m ≠ 1000000000000 → 2 * (((Finset.range (m + 1)).filter (fun a => IsPrimePow a ∧ ¬ a.Prime)).card : ℝ) * Real.log (m : ℝ) ^ 2 < (m : ℝ) / 2
theorem main : H1 → H2 → OMA.R_oeis_a087942_R1_H2_R1.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1000000000000
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a087942_R1_H2_R1_H2_R1
