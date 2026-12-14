import OMAReductions.R_OeisA250131_conjecture_1_R3
import Mathlib

open Nat OeisA250131

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA250131_conjecture_1_R3_H1_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → m = 2 → 10 ^ (a m - 1) ≤ (3 : ℕ) ^ m
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → m ≠ 2 → 10 ^ (a m - 1) ≤ (3 : ℕ) ^ m
theorem main : H1 → H2 → OMA.R_OeisA250131_conjecture_1_R3.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 2
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_OeisA250131_conjecture_1_R3_H1_R1
