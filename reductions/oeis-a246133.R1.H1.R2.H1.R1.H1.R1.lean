import OMAReductions.R_oeis_a246133_R1_H1_R2_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a246133_R1_H1_R2_H1_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ^ 4 ∣ Nat.centralBinom p - 2 → p = 7 → (p : ℤ) ∣ (bernoulli (p - 3)).num
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ^ 4 ∣ Nat.centralBinom p - 2 → p ≠ 7 → (p : ℤ) ∣ (bernoulli (p - 3)).num
theorem main : H1 → H2 → OMA.R_oeis_a246133_R1_H1_R2_H1_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 7
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a246133_R1_H1_R2_H1_R1_H1_R1
