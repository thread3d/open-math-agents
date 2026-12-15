import OMAReductions.R_oeis_a246133_R1_H1_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a246133_R1_H1_R1_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p = 5 → (p ^ 4 ∣ Nat.centralBinom p - 2 ↔ (p : ℤ) ∣ (bernoulli (p - 3)).num)
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≠ 5 → (p ^ 4 ∣ Nat.centralBinom p - 2 ↔ (p : ℤ) ∣ (bernoulli (p - 3)).num)
theorem main : H1 → H2 → OMA.R_oeis_a246133_R1_H1_R1_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 5
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a246133_R1_H1_R1_H2_R1_H1_R1
