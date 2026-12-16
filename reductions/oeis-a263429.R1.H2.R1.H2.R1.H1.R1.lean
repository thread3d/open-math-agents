import OMAReductions.R_oeis_a263429_R1_H2_R1_H2_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a263429_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p % 4 = 3 → p ≠ 16843 → p ≠ 2124679 → (p : ℤ) ^ 2 ∣ (bernoulli (p - 3)).num → p = 7 → ¬ (p : ℤ) ^ 2 ∣ (bernoulli (2 * p - 4)).num
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p % 4 = 3 → p ≠ 16843 → p ≠ 2124679 → (p : ℤ) ^ 2 ∣ (bernoulli (p - 3)).num → p ≠ 7 → ¬ (p : ℤ) ^ 2 ∣ (bernoulli (2 * p - 4)).num
theorem main : H1 → H2 → OMA.R_oeis_a263429_R1_H2_R1_H2_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  intro h6
  by_cases h : p = 7
  · exact hA p h1 h2 h3 h4 h5 h6 h
  · exact hB p h1 h2 h3 h4 h5 h6 h
end OMA.R_oeis_a263429_R1_H2_R1_H2_R1_H1_R1
