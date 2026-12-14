import OMAReductions.R_CollatzConjecture_collatz_conjecture_R1_H2_R1
import Mathlib

open CollatzConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n < 1000 → n = 1 → ∃ m : ℕ, collatzStep^[m] n = 1
def H2 : Prop := ∀ n : ℕ, 0 < n → n < 1000 → n ≠ 1 → ∃ m : ℕ, collatzStep^[m] n = 1
theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H1_R1
