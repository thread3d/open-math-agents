import OMAReductions.R_OeisA2326_conjecture2_R2_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA2326_conjecture2_R2_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 1000 < p → p ≤ 10 ^ 6 → p ^ 2 ∣ 2 ^ (p - 1) - 1 → p = 2 → ¬ p ^ 3 ∣ 2 ^ (p - 1) - 1
def H2 : Prop := ∀ p : ℕ, p.Prime → 1000 < p → p ≤ 10 ^ 6 → p ^ 2 ∣ 2 ^ (p - 1) - 1 → p ≠ 2 → ¬ p ^ 3 ∣ 2 ^ (p - 1) - 1
theorem main : H1 → H2 → OMA.R_OeisA2326_conjecture2_R2_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : p = 2
  · exact hA p h1 h2 h3 h4 h
  · exact hB p h1 h2 h3 h4 h
end OMA.R_OeisA2326_conjecture2_R2_H2_R1_H1_R1
