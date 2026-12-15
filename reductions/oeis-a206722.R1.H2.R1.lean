import OMAReductions.R_oeis_a206722_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a206722_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 50 < n → n = 51 → ((OMA.S_oeis_a206722.p (n + 1) : ℝ) ^ (1 / ((n + 1 : ℕ) : ℝ))) < (OMA.S_oeis_a206722.p n : ℝ) ^ (1 / (n : ℝ))
def H2 : Prop := ∀ n : ℕ, 50 < n → n ≠ 51 → ((OMA.S_oeis_a206722.p (n + 1) : ℝ) ^ (1 / ((n + 1 : ℕ) : ℝ))) < (OMA.S_oeis_a206722.p n : ℝ) ^ (1 / (n : ℝ))
theorem main : H1 → H2 → OMA.R_oeis_a206722_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 51
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a206722_R1_H2_R1
