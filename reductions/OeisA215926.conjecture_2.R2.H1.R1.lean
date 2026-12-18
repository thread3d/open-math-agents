import OMAReductions.R_OeisA215926_conjecture_2_R2
import Mathlib

open OeisA215926

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA215926_conjecture_2_R2_H1_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → m = 1 → 2 ≤ nextPrimeTwoPow m ∧ a (nextPrimeTwoPow m) = 2 ^ m
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → m ≠ 1 → 2 ≤ nextPrimeTwoPow m ∧ a (nextPrimeTwoPow m) = 2 ^ m
theorem main : H1 → H2 → OMA.R_OeisA215926_conjecture_2_R2.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_OeisA215926_conjecture_2_R2_H1_R1
