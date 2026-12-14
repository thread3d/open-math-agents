import OMAReductions.R_OeisA100800_conjecture_R1
import Mathlib

open OeisA100800
open Function

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA100800_conjecture_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 10 ≤ n → 3 ∣ n → n = 12 → ∃ k : ℕ, n ∣ f^[k + 1] n
def H2 : Prop := ∀ n : ℕ, 10 ≤ n → 3 ∣ n → n ≠ 12 → ∃ k : ℕ, n ∣ f^[k + 1] n
theorem main : H1 → H2 → OMA.R_OeisA100800_conjecture_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 12
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA100800_conjecture_R1_H1_R1
