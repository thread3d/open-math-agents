import OMAReductions.R_oeis_a144105_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a144105_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 50 → n = 1 → (Real.log (OMA.S_oeis_a144105.p (n+1) : ℝ) / Real.log (OMA.S_oeis_a144105.p n : ℝ)) ^ n < Real.exp 1
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 50 → n ≠ 1 → (Real.log (OMA.S_oeis_a144105.p (n+1) : ℝ) / Real.log (OMA.S_oeis_a144105.p n : ℝ)) ^ n < Real.exp 1
theorem main : H1 → H2 → OMA.R_oeis_a144105_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a144105_R1_H2_R1
