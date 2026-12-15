import OMAReductions.R_OeisA212496_conjecture_3_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA212496_conjecture_3_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 3000000 < n → n ≤ 729000000000000 → 0 ≤ OeisA212496.a n → n = 3000001 → 100 * (OeisA212496.a n) ^ 2 ≤ 529 * (n : ℤ)
def H2 : Prop := ∀ n : ℕ, 3000000 < n → n ≤ 729000000000000 → 0 ≤ OeisA212496.a n → n ≠ 3000001 → 100 * (OeisA212496.a n) ^ 2 ≤ 529 * (n : ℤ)
theorem main : H1 → H2 → OMA.R_OeisA212496_conjecture_3_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 3000001
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA212496_conjecture_3_R1_H2_R1_H1_R1
