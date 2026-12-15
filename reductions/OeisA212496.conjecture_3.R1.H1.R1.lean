import OMAReductions.R_OeisA212496_conjecture_3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA212496_conjecture_3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 5892 < n → n ≤ 3000000 → n = 5893 → (OeisA212496.a n : ℝ) < Real.sqrt (n : ℝ) * Real.log (Real.log (n : ℝ))
def H2 : Prop := ∀ n : ℕ, 5892 < n → n ≤ 3000000 → n ≠ 5893 → (OeisA212496.a n : ℝ) < Real.sqrt (n : ℝ) * Real.log (Real.log (n : ℝ))
theorem main : H1 → H2 → OMA.R_OeisA212496_conjecture_3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5893
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA212496_conjecture_3_R1_H1_R1
