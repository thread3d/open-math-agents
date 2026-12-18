import OMAReductions.R_oeis_a054030_R2
import Mathlib

open ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a054030_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k = 3 → {n : ℕ | 0 < n ∧ sigma 1 n = k * n ∧ Odd n ∧ ¬ Squarefree n}.Finite
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≠ 3 → {n : ℕ | 0 < n ∧ sigma 1 n = k * n ∧ Odd n ∧ ¬ Squarefree n}.Finite
theorem main : H1 → H2 → OMA.R_oeis_a054030_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 3
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a054030_R2_H2_R1
