import OMAReductions.R_oeis_a127356_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a127356_R2_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 35000 < p → p = 35001 → ∃ k : ℕ, 0 < k ∧ (k ^ 2 + p).Prime
def H2 : Prop := ∀ p : ℕ, p.Prime → 35000 < p → p ≠ 35001 → ∃ k : ℕ, 0 < k ∧ (k ^ 2 + p).Prime
theorem main : H1 → H2 → OMA.R_oeis_a127356_R2.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 35001
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a127356_R2_H2_R1
