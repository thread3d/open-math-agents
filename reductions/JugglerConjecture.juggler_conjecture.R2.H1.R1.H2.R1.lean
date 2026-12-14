import OMAReductions.R_JugglerConjecture_juggler_conjecture_R2_H1_R1
import Mathlib

open JugglerConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_JugglerConjecture_juggler_conjecture_R2_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → ∃ B : ℕ, ∀ K : ℕ, ∃ k : ℕ, K ≤ k ∧ jugglerStep^[k] n ≤ B
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → ∃ B : ℕ, ∀ K : ℕ, ∃ k : ℕ, K ≤ k ∧ jugglerStep^[k] n ≤ B
theorem main : H1 → H2 → OMA.R_JugglerConjecture_juggler_conjecture_R2_H1_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_JugglerConjecture_juggler_conjecture_R2_H1_R1_H2_R1
