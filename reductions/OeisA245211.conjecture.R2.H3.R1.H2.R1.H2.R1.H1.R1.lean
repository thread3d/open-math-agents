import OMAReductions.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Squarefree n → 3 ≤ n.primeFactors.card → (∀ p : ℕ, p.Prime → p ∣ 2 ^ n.primeFactors.card + 1 → p % 3 ≠ 2) → n = 1 → OeisA245211.a n ≠ n
def H2 : Prop := ∀ n : ℕ, Squarefree n → 3 ≤ n.primeFactors.card → (∀ p : ℕ, p.Prime → p ∣ 2 ^ n.primeFactors.card + 1 → p % 3 ≠ 2) → n ≠ 1 → OeisA245211.a n ≠ n
theorem main : H1 → H2 → OMA.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_OeisA245211_conjecture_R2_H3_R1_H2_R1_H2_R1_H1_R1
