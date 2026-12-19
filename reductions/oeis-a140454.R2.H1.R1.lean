import OMAReductions.R_oeis_a140454_R2
import Mathlib

open OMA.S_oeis_a140454

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a140454_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k ≤ 9 → k = 1 → ([4, 13, 52, 259, 1595, 10548, 74914, 563533, 4387106] : List ℕ).getD (k - 1) 0 ≤ a k
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≤ 9 → k ≠ 1 → ([4, 13, 52, 259, 1595, 10548, 74914, 563533, 4387106] : List ℕ).getD (k - 1) 0 ≤ a k
theorem main : H1 → H2 → OMA.R_oeis_a140454_R2.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a140454_R2_H1_R1
