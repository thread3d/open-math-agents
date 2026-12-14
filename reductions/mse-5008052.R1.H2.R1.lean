import OMAReductions.R_mse_5008052_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_mse_5008052_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 30000 < p → p = 30001 → ∃ n : ℤ, ∃ q : ℕ, q.Prime ∧ (p : ℤ) = n ^ 2 - q
def H2 : Prop := ∀ p : ℕ, p.Prime → 30000 < p → p ≠ 30001 → ∃ n : ℤ, ∃ q : ℕ, q.Prime ∧ (p : ℤ) = n ^ 2 - q
theorem main : H1 → H2 → OMA.R_mse_5008052_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 30001
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_mse_5008052_R1_H2_R1
