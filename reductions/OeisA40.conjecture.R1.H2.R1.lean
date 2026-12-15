import OMAReductions.R_OeisA40_conjecture_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA40_conjecture_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000000 < n → n = 3000001 → Real.log (Real.log (OeisA40.a (n + 1) : ℝ)) - Real.log (Real.log (OeisA40.a n : ℝ)) < 1 / (n : ℝ)
def H2 : Prop := ∀ n : ℕ, 3000000 < n → n ≠ 3000001 → Real.log (Real.log (OeisA40.a (n + 1) : ℝ)) - Real.log (Real.log (OeisA40.a n : ℝ)) < 1 / (n : ℝ)
theorem main : H1 → H2 → OMA.R_OeisA40_conjecture_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3000001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA40_conjecture_R1_H2_R1
