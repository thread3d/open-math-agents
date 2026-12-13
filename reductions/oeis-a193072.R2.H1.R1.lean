import OMAReductions.R_oeis_a193072_R2
import Mathlib

open OMA.S_oeis_a193072 Finset ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a193072_R2_H1_R1

def H1 : Prop := ∀ N : ℕ, IsTerm N → N = 1 → 1 < N ∧ ¬ IsPrimePow N
def H2 : Prop := ∀ N : ℕ, IsTerm N → N ≠ 1 → 1 < N ∧ ¬ IsPrimePow N
theorem main : H1 → H2 → OMA.R_oeis_a193072_R2.H1 := by
  intro hA hB N
  intro h1
  by_cases h : N = 1
  · exact hA N h1 h
  · exact hB N h1 h
end OMA.R_oeis_a193072_R2_H1_R1
