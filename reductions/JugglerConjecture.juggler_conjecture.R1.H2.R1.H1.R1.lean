import OMAReductions.R_JugglerConjecture_juggler_conjecture_R1_H2_R1
import Mathlib

open JugglerConjecture

/-! Split at the least admissible value. -/

namespace OMA.R_JugglerConjecture_juggler_conjecture_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1001 → ∃ B : ℕ, ∀ t : ℕ, ∃ k : ℕ, t ≤ k ∧ jugglerStep^[k] n ≤ B
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1001 → ∃ B : ℕ, ∀ t : ℕ, ∃ k : ℕ, t ≤ k ∧ jugglerStep^[k] n ≤ B
theorem main : H1 → H2 → OMA.R_JugglerConjecture_juggler_conjecture_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_JugglerConjecture_juggler_conjecture_R1_H2_R1_H1_R1
