import OMAReductions.R_OeisA245211_conjecture_R2_H4_R2
import Mathlib

open Finset OeisA245211

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA245211_conjecture_R2_H4_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n.primeFactors.card = 3 → ¬ Squarefree n → (∀ p : ℕ, p ∈ n.primeFactors → 6 ≤ p) → n = 1 → OeisA245211.a n ≠ n
def H2 : Prop := ∀ n : ℕ, 0 < n → n.primeFactors.card = 3 → ¬ Squarefree n → (∀ p : ℕ, p ∈ n.primeFactors → 6 ≤ p) → n ≠ 1 → OeisA245211.a n ≠ n
theorem main : H1 → H2 → OMA.R_OeisA245211_conjecture_R2_H4_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_OeisA245211_conjecture_R2_H4_R2_H2_R1
