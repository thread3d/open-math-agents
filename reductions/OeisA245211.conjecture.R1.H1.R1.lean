import OMAReductions.R_OeisA245211_conjecture_R1
import Mathlib

open Finset OeisA245211

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA245211_conjecture_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → a n = n → n = 1 → ∃ m p q : ℕ, n = m*p*q ∧ p.Prime ∧ q.Prime ∧ m.Coprime p ∧ (m*p).Coprime q
def H2 : Prop := ∀ n : ℕ, 0 < n → a n = n → n ≠ 1 → ∃ m p q : ℕ, n = m*p*q ∧ p.Prime ∧ q.Prime ∧ m.Coprime p ∧ (m*p).Coprime q
theorem main : H1 → H2 → OMA.R_OeisA245211_conjecture_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA245211_conjecture_R1_H1_R1
