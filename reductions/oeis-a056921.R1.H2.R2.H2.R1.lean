import OMAReductions.R_oeis_a056921_R1_H2_R2
import Mathlib

open OMA.S_oeis_a056921

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a056921_R1_H2_R2_H2_R1

def H1 : Prop := ∀ s : ℕ, s.Prime → 3072 ≤ s → s % 4 = 1 → s = 3089 → ¬ s ∣ a (s - 1)
def H2 : Prop := ∀ s : ℕ, s.Prime → 3072 ≤ s → s % 4 = 1 → s ≠ 3089 → ¬ s ∣ a (s - 1)
theorem main : H1 → H2 → OMA.R_oeis_a056921_R1_H2_R2.H2 := by
  intro hA hB s
  intro h1
  intro h2
  intro h3
  by_cases h : s = 3089
  · exact hA s h1 h2 h3 h
  · exact hB s h1 h2 h3 h
end OMA.R_oeis_a056921_R1_H2_R2_H2_R1
