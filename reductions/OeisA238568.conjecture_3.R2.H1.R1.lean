import OMAReductions.R_OeisA238568_conjecture_3_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA238568_conjecture_3_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 6 < n → n ≤ 100 → n = 7 → ∃ k : ℕ, 0 < k ∧ k < n ∧ Nat.Prime (n ^ 2 + Nat.primeCounting (k * n) - 1)
def H2 : Prop := ∀ n : ℕ, 6 < n → n ≤ 100 → n ≠ 7 → ∃ k : ℕ, 0 < k ∧ k < n ∧ Nat.Prime (n ^ 2 + Nat.primeCounting (k * n) - 1)
theorem main : H1 → H2 → OMA.R_OeisA238568_conjecture_3_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 7
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA238568_conjecture_3_R2_H1_R1
