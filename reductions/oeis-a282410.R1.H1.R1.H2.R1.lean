import OMAReductions.R_oeis_a282410_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282410_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≤ 1000 → p = 5 → Nat.choose (2 * p - 1) (p - 1) % p ^ 5 ≠ 1
def H2 : Prop := ∀ p : ℕ, p.Prime → 5 ≤ p → p ≤ 1000 → p ≠ 5 → Nat.choose (2 * p - 1) (p - 1) % p ^ 5 ≠ 1
theorem main : H1 → H2 → OMA.R_oeis_a282410_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  by_cases h : p = 5
  · exact hA p h1 h2 h3 h
  · exact hB p h1 h2 h3 h
end OMA.R_oeis_a282410_R1_H1_R1_H2_R1
