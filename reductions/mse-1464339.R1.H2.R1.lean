import OMAReductions.R_mse_1464339_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_1464339_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 15000 < p → p = 15001 → ∃ q : ℕ, q.Prime ∧ ((p - 1) * q - 1).Prime
def H2 : Prop := ∀ p : ℕ, p.Prime → 15000 < p → p ≠ 15001 → ∃ q : ℕ, q.Prime ∧ ((p - 1) * q - 1).Prime
theorem main : H1 → H2 → OMA.R_mse_1464339_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 15001
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_mse_1464339_R1_H2_R1
