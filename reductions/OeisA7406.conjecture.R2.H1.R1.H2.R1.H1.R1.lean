import OMAReductions.R_OeisA7406_conjecture_R2_H1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA7406_conjecture_R2_H1_R1_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 2047 < p → p ^ 2 ∣ OeisA7406.a ((p - 1) / 2) → p = 2048 → p ∣ (bernoulli' (p - 3)).num.natAbs
def H2 : Prop := ∀ p : ℕ, p.Prime → 2047 < p → p ^ 2 ∣ OeisA7406.a ((p - 1) / 2) → p ≠ 2048 → p ∣ (bernoulli' (p - 3)).num.natAbs
theorem main : H1 → H2 → OMA.R_OeisA7406_conjecture_R2_H1_R1_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 2048
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_OeisA7406_conjecture_R2_H1_R1_H2_R1_H1_R1
