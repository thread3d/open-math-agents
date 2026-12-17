import OMAReductions.R_oeis_a394263_R1_H2_R1
import Mathlib

open OMA.S_oeis_a394263

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a394263_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → 10 ∣ k → k = 10 → dist2 k ≠ 0
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → 10 ∣ k → k ≠ 10 → dist2 k ≠ 0
theorem main : H1 → H2 → OMA.R_oeis_a394263_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 10
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a394263_R1_H2_R1_H2_R1
