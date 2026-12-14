import OMAReductions.R_oeis_a308691_R1
import Mathlib

open OMA.S_oeis_a308691

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a308691_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 229 < k → k ≤ 1000 → k = 230 → ¬ P k
def H2 : Prop := ∀ k : ℕ, 229 < k → k ≤ 1000 → k ≠ 230 → ¬ P k
theorem main : H1 → H2 → OMA.R_oeis_a308691_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 230
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a308691_R1_H2_R1
