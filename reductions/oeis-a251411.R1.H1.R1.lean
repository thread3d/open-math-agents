import OMAReductions.R_oeis_a251411_R1
import Mathlib

open OMA.S_oeis_a251411

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a251411_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, k ≤ 86 → k = 1 → ((1 ≤ k ∧ a k = k) ↔ k ∈ ({1, 2, 3, 4, 12, 50, 86} : Set ℕ))
def H2 : Prop := ∀ k : ℕ, k ≤ 86 → k ≠ 1 → ((1 ≤ k ∧ a k = k) ↔ k ∈ ({1, 2, 3, 4, 12, 50, 86} : Set ℕ))
theorem main : H1 → H2 → OMA.R_oeis_a251411_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a251411_R1_H1_R1
