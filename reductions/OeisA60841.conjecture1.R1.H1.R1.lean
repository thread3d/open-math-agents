import OMAReductions.R_OeisA60841_conjecture1_R1
import Mathlib

open OeisA60841

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA60841_conjecture1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → ((lcmMatrix n).det)⁻¹.den = 1 → n = 1 → n ∈ integerDetN
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → ((lcmMatrix n).det)⁻¹.den = 1 → n ≠ 1 → n ∈ integerDetN
theorem main : H1 → H2 → OMA.R_OeisA60841_conjecture1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA60841_conjecture1_R1_H1_R1
