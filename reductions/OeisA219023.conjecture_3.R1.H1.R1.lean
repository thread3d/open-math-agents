import OMAReductions.R_OeisA219023_conjecture_3_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA219023_conjecture_3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1828 < n → n ≤ 1934 → n = 1829 → ∃ p : ℕ, p.Prime ∧ p < n ∧ Nat.Prime (n ^ 2 - n - p) ∧ Nat.Prime (n ^ 2 + n + p)
def H2 : Prop := ∀ n : ℕ, 1828 < n → n ≤ 1934 → n ≠ 1829 → ∃ p : ℕ, p.Prime ∧ p < n ∧ Nat.Prime (n ^ 2 - n - p) ∧ Nat.Prime (n ^ 2 + n + p)
theorem main : H1 → H2 → OMA.R_OeisA219023_conjecture_3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1829
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA219023_conjecture_3_R1_H1_R1
