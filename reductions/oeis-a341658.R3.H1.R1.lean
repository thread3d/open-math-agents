import OMAReductions.R_oeis_a341658_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a341658_R3_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 193 < p → p = 197 → ((p^2 - 1).divisors.card = 32 ↔ ∃ t : ℕ, (t.Prime ∧ (6*t-1).Prime ∧ p = 12*t-1) ∨ ((3*t+1).Prime ∧ (2*t+1).Prime ∧ p = 12*t+5) ∨ ((2*t+1).Prime ∧ (3*t+2).Prime ∧ p = 12*t+7) ∨ (t.Prime ∧ (6*t+1).Prime ∧ p = 12*t+1))
def H2 : Prop := ∀ p : ℕ, p.Prime → 193 < p → p ≠ 197 → ((p^2 - 1).divisors.card = 32 ↔ ∃ t : ℕ, (t.Prime ∧ (6*t-1).Prime ∧ p = 12*t-1) ∨ ((3*t+1).Prime ∧ (2*t+1).Prime ∧ p = 12*t+5) ∨ ((2*t+1).Prime ∧ (3*t+2).Prime ∧ p = 12*t+7) ∨ (t.Prime ∧ (6*t+1).Prime ∧ p = 12*t+1))
theorem main : H1 → H2 → OMA.R_oeis_a341658_R3.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 197
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a341658_R3_H1_R1
