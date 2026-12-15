import OMAReductions.R_OeisA38098_conjecture2_R2_H3_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA38098_conjecture2_R2_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 15646 < n → n = 15647 → (((n + 1) ^ 2).primeCounting - (n ^ 2).primeCounting) * n ^ 2 ≤ (2 * n + 1) * (n ^ 2).primeCounting
def H2 : Prop := ∀ n : ℕ, 15646 < n → n ≠ 15647 → (((n + 1) ^ 2).primeCounting - (n ^ 2).primeCounting) * n ^ 2 ≤ (2 * n + 1) * (n ^ 2).primeCounting
theorem main : H1 → H2 → OMA.R_OeisA38098_conjecture2_R2_H3_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 15647
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA38098_conjecture2_R2_H3_R1_H1_R1
