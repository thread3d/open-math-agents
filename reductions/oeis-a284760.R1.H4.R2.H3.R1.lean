import OMAReductions.R_oeis_a284760_R1_H4_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a284760_R1_H4_R2_H3_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → (p : ℤ) ∣ (bernoulli (p - 3)).num → p = 7 → ¬ (p : ℤ) ^ 2 ∣ (bernoulli (p - 3)).num
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → (p : ℤ) ∣ (bernoulli (p - 3)).num → p ≠ 7 → ¬ (p : ℤ) ^ 2 ∣ (bernoulli (p - 3)).num
theorem main : H1 → H2 → OMA.R_oeis_a284760_R1_H4_R2.H3 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 7
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a284760_R1_H4_R2_H3_R1
