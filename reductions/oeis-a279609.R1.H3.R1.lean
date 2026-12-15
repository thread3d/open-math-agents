import OMAReductions.R_oeis_a279609_R1
import Mathlib

open Real Set OMA.S_oeis_a279609

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a279609_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 5040 < n → n = 5041 → (ArithmeticFunction.sigma 1 n : ℝ) / n ≤ exp eulerMascheroniConstant * log (log n)
def H2 : Prop := ∀ n : ℕ, 5040 < n → n ≠ 5041 → (ArithmeticFunction.sigma 1 n : ℝ) / n ≤ exp eulerMascheroniConstant * log (log n)
theorem main : H1 → H2 → OMA.R_oeis_a279609_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 5041
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a279609_R1_H3_R1
