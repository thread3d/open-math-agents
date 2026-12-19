import OMAReductions.R_oeis_a176934_R1_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a176934_R1_H2_R2_H2_R1

def H1 : Prop := ∀ a : ℕ, 28 ≤ a → a = 28 → ¬ (7 ^ (2 ^ a) + 10 ^ (2 ^ a)).Prime
def H2 : Prop := ∀ a : ℕ, 28 ≤ a → a ≠ 28 → ¬ (7 ^ (2 ^ a) + 10 ^ (2 ^ a)).Prime
theorem main : H1 → H2 → OMA.R_oeis_a176934_R1_H2_R2.H2 := by
  intro hA hB a
  intro h1
  by_cases h : a = 28
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_oeis_a176934_R1_H2_R2_H2_R1
