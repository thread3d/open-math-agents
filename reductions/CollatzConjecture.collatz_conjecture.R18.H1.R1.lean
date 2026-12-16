import OMAReductions.R_CollatzConjecture_collatz_conjecture_R18
import Mathlib

open CollatzConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_CollatzConjecture_collatz_conjecture_R18_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 ≤ n → (n % 128 = 39 ∨ n % 128 = 71 ∨ n % 128 = 103 ∨ n % 32 = 15 ∨ n % 32 = 19) → n = 2 → ∃ k : ℕ, collatzStep^[k] n < n
def H2 : Prop := ∀ n : ℕ, 2 ≤ n → (n % 128 = 39 ∨ n % 128 = 71 ∨ n % 128 = 103 ∨ n % 32 = 15 ∨ n % 32 = 19) → n ≠ 2 → ∃ k : ℕ, collatzStep^[k] n < n
theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R18.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_CollatzConjecture_collatz_conjecture_R18_H1_R1
