import OMAReductions.R_oeis_a228947_R1_H3_R2
import Mathlib

open ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a228947_R1_H3_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 5 ≤ m.primeFactors.card → m = 5 → ArithmeticFunction.sigma 1 (m ^ 2) ≠ m ^ 2 + Nat.totient (m ^ 2)
def H2 : Prop := ∀ m : ℕ, Odd m → 5 ≤ m.primeFactors.card → m ≠ 5 → ArithmeticFunction.sigma 1 (m ^ 2) ≠ m ^ 2 + Nat.totient (m ^ 2)
theorem main : H1 → H2 → OMA.R_oeis_a228947_R1_H3_R2.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 5
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a228947_R1_H3_R2_H2_R1
