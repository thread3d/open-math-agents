import OMAReductions.R_oeis_a136958_R1_H3_R1
import Mathlib

open OMA.S_oeis_a136958

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a136958_R1_H3_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 10 ^ 18 ≤ k → k % 10000 = 448 → k = 1000000000000000448 → ¬ IsTerm k
def H2 : Prop := ∀ k : ℕ, 10 ^ 18 ≤ k → k % 10000 = 448 → k ≠ 1000000000000000448 → ¬ IsTerm k
theorem main : H1 → H2 → OMA.R_oeis_a136958_R1_H3_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1000000000000000448
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a136958_R1_H3_R1_H1_R1
