import OMAReductions.R_oeis_a334763_R1
import Mathlib

open OMA.S_oeis_a334763

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a334763_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 20 < n → n = 21 → 4 * ulam (n + 1) ≤ 5 * ulam n
def H2 : Prop := ∀ n : ℕ, 20 < n → n ≠ 21 → 4 * ulam (n + 1) ≤ 5 * ulam n
theorem main : H1 → H2 → OMA.R_oeis_a334763_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 21
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a334763_R1_H2_R1
