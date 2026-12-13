import OMAReductions.R_OeisA223086_conjecture_R1_H2_R1
import Mathlib

open OeisA223086

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA223086_conjecture_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k ≤ 1048576 → k = 1 → (step^[k]) 64 ≠ 64
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≤ 1048576 → k ≠ 1 → (step^[k]) 64 ≠ 64
theorem main : H1 → H2 → OMA.R_OeisA223086_conjecture_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_OeisA223086_conjecture_R1_H2_R1_H1_R1
