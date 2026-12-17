import OMAReductions.R_oeis_a274605_R1
import Mathlib

open OMA.S_oeis_a274605

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a274605_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 23268 < k → k = 23269 → ¬ IsTerm k
def H2 : Prop := ∀ k : ℕ, 23268 < k → k ≠ 23269 → ¬ IsTerm k
theorem main : H1 → H2 → OMA.R_oeis_a274605_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 23269
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a274605_R1_H2_R1
