import OMAReductions.R_oeis_a005479_R1_H2_R2
import Mathlib

open OMA.S_oeis_a005479

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a005479_R1_H2_R2_H2_R1

def H1 : Prop := ∀ a : ℕ, 9 < a → a = 10 → ¬ (lucas (2 ^ a)).Prime
def H2 : Prop := ∀ a : ℕ, 9 < a → a ≠ 10 → ¬ (lucas (2 ^ a)).Prime
theorem main : H1 → H2 → OMA.R_oeis_a005479_R1_H2_R2.H2 := by
  intro hA hB a
  intro h1
  by_cases h : a = 10
  · exact hA a h1 h
  · exact hB a h1 h
end OMA.R_oeis_a005479_R1_H2_R2_H2_R1
