import OMAReductions.R_oeis_a098699_R1
import Mathlib

open OMA.S_oeis_a098699

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a098699_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 8 < k → k = 9 → 0 < a (2 * k) ∧ a (2 * k) ≤ k ^ 2
def H2 : Prop := ∀ k : ℕ, 8 < k → k ≠ 9 → 0 < a (2 * k) ∧ a (2 * k) ≤ k ^ 2
theorem main : H1 → H2 → OMA.R_oeis_a098699_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 9
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a098699_R1_H2_R1
