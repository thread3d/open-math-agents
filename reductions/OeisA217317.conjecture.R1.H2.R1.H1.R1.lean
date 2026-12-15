import OMAReductions.R_OeisA217317_conjecture_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA217317_conjecture_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 4000000000000000000 < n → n = 4000000000000000001 → ∃ d : ℕ, 0 < d ∧ d < (Nat.log 2 n + 1) ^ 2 ∧ Nat.Prime (n ^ 2 + d)
def H2 : Prop := ∀ n : ℕ, 4000000000000000000 < n → n ≠ 4000000000000000001 → ∃ d : ℕ, 0 < d ∧ d < (Nat.log 2 n + 1) ^ 2 ∧ Nat.Prime (n ^ 2 + d)
theorem main : H1 → H2 → OMA.R_OeisA217317_conjecture_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4000000000000000001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA217317_conjecture_R1_H2_R1_H1_R1
