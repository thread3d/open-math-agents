import OMAReductions.R_oeis_a110074_R1_H3_R1
import Mathlib

open OMA.S_oeis_a110074 ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a110074_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 < n → 4 ≤ n.primeFactorsList.length → 4 ∣ n → ¬ 3 ∣ n → ¬ IsPrimePow n → 3 * n.totient.totient < n.totient → n = 2 → ¬ P n
def H2 : Prop := ∀ n : ℕ, 1 < n → 4 ≤ n.primeFactorsList.length → 4 ∣ n → ¬ 3 ∣ n → ¬ IsPrimePow n → 3 * n.totient.totient < n.totient → n ≠ 2 → ¬ P n
theorem main : H1 → H2 → OMA.R_oeis_a110074_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  intro h6
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h5 h6 h
  · exact hB n h1 h2 h3 h4 h5 h6 h
end OMA.R_oeis_a110074_R1_H3_R1_H1_R1
