import OMAReductions.R_oeis_a341658_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a341658_R2_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → (24*k+5).Prime → (6*k+1).Prime → (4*k+1).Prime → k = 1 → ((24*k+5)^2-1).divisors.card = 32
def H2 : Prop := ∀ k : ℕ, 0 < k → (24*k+5).Prime → (6*k+1).Prime → (4*k+1).Prime → k ≠ 1 → ((24*k+5)^2-1).divisors.card = 32
theorem main : H1 → H2 → OMA.R_oeis_a341658_R2.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : k = 1
  · exact hA k h1 h2 h3 h4 h
  · exact hB k h1 h2 h3 h4 h
end OMA.R_oeis_a341658_R2_H1_R1
