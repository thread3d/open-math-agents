import OMAReductions.R_OeisA212496_conjecture_6_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA212496_conjecture_6_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1000000 < n → n ≤ 625000000000000 → n = 1000001 → -(7 / 3 : ℝ) ≤ (OeisA212496.b n : ℝ) * Real.sqrt (n : ℝ)
def H2 : Prop := ∀ n : ℕ, 1000000 < n → n ≤ 625000000000000 → n ≠ 1000001 → -(7 / 3 : ℝ) ≤ (OeisA212496.b n : ℝ) * Real.sqrt (n : ℝ)
theorem main : H1 → H2 → OMA.R_OeisA212496_conjecture_6_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1000001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA212496_conjecture_6_R1_H2_R1_H1_R1
