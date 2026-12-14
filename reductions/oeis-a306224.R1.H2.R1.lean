import OMAReductions.R_oeis_a306224_R1
import Mathlib

open OMA.S_oeis_a306224

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a306224_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → ∀ᶠ n : ℕ in Filter.atTop, a n ^ k ≤ n
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → ∀ᶠ n : ℕ in Filter.atTop, a n ^ k ≤ n
theorem main : H1 → H2 → OMA.R_oeis_a306224_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a306224_R1_H2_R1
