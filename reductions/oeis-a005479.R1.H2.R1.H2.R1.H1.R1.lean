import OMAReductions.R_oeis_a005479_R1_H2_R1_H2_R1
import Mathlib

open OMA.S_oeis_a005479

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a005479_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ a : ℕ, 13 ≤ a → a ≤ 17 → a = 13 → ¬ (lucas (2 ^ a)).Prime
def H2 : Prop := ∀ a : ℕ, 13 ≤ a → a ≤ 17 → a ≠ 13 → ¬ (lucas (2 ^ a)).Prime
theorem main : H1 → H2 → OMA.R_oeis_a005479_R1_H2_R1_H2_R1.H1 := by
  intro hA hB a
  intro h1
  intro h2
  by_cases h : a = 13
  · exact hA a h1 h2 h
  · exact hB a h1 h2 h
end OMA.R_oeis_a005479_R1_H2_R1_H2_R1_H1_R1
