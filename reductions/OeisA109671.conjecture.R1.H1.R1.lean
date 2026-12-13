import OMAReductions.R_OeisA109671_conjecture_R1
import Mathlib

open OeisA109671

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA109671_conjecture_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → a (3 * 2 ^ k - 1) = 1
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → a (3 * 2 ^ k - 1) = 1
theorem main : H1 → H2 → OMA.R_OeisA109671_conjecture_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_OeisA109671_conjecture_R1_H1_R1
