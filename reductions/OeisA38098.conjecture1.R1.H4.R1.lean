import OMAReductions.R_OeisA38098_conjecture1_R1
import Mathlib

open Real

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA38098_conjecture1_R1_H4_R1

def H1 : Prop := ∀ n : ℕ, 10 ^ 10 ≤ n ^ 3 → n < 10 ^ 7 → n = 2155 → (Nat.primeCounting ((n + 1) ^ 3) : ℚ) / ((n + 1) ^ 3 : ℚ) < (Nat.primeCounting (n ^ 3) : ℚ) / (n ^ 3 : ℚ)
def H2 : Prop := ∀ n : ℕ, 10 ^ 10 ≤ n ^ 3 → n < 10 ^ 7 → n ≠ 2155 → (Nat.primeCounting ((n + 1) ^ 3) : ℚ) / ((n + 1) ^ 3 : ℚ) < (Nat.primeCounting (n ^ 3) : ℚ) / (n ^ 3 : ℚ)
theorem main : H1 → H2 → OMA.R_OeisA38098_conjecture1_R1.H4 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2155
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA38098_conjecture1_R1_H4_R1
