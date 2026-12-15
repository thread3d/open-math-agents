import OMAReductions.R_mo_235576_R1_H2_R1
import Mathlib

open OMA.S_mo_235576

/-! Split at the least admissible value. -/

namespace OMA.R_mo_235576_R1_H2_R1_H1_R1

def H1 : Prop := ∀ b : ℕ, Odd b → 1 < b → ¬ IsPrimePow b → 3 < b.minFac → b = 2 → ArithmeticFunction.sigma 1 (2 * b ^ 2) ≠ 2 * (2 * b ^ 2) - 1
def H2 : Prop := ∀ b : ℕ, Odd b → 1 < b → ¬ IsPrimePow b → 3 < b.minFac → b ≠ 2 → ArithmeticFunction.sigma 1 (2 * b ^ 2) ≠ 2 * (2 * b ^ 2) - 1
theorem main : H1 → H2 → OMA.R_mo_235576_R1_H2_R1.H1 := by
  intro hA hB b
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : b = 2
  · exact hA b h1 h2 h3 h4 h
  · exact hB b h1 h2 h3 h4 h
end OMA.R_mo_235576_R1_H2_R1_H1_R1
