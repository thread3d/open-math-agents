import OMAReductions.R_oeis_a239669_R1
import Mathlib

open OMA.S_oeis_a239669 ArithmeticFunction
open scoped ArithmeticFunction.Omega

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a239669_R1_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 13 < p → p = 13 → 6 ≤ Ω (p-1) + Ω (p+1)
def H2 : Prop := ∀ p : ℕ, p.Prime → 13 < p → p ≠ 13 → 6 ≤ Ω (p-1) + Ω (p+1)
theorem main : H1 → H2 → OMA.R_oeis_a239669_R1.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 13
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a239669_R1_H1_R1
