import OMAReductions.R_OeisA1599_eq_one_of_odd_of_a_R1_H2_R2
import Mathlib

open ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA1599_eq_one_of_odd_of_a_R1_H2_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, Odd n → ¬ Squarefree n → 3 ≤ n.primeFactors.card → 1 < (sigma 1 n).gcd n → n = 2 → ¬ (sigma 1 n / (sigma 1 n).gcd n ∣ sigma 0 n)
def H2 : Prop := ∀ n : ℕ, Odd n → ¬ Squarefree n → 3 ≤ n.primeFactors.card → 1 < (sigma 1 n).gcd n → n ≠ 2 → ¬ (sigma 1 n / (sigma 1 n).gcd n ∣ sigma 0 n)
theorem main : H1 → H2 → OMA.R_OeisA1599_eq_one_of_odd_of_a_R1_H2_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_OeisA1599_eq_one_of_odd_of_a_R1_H2_R2_H2_R1
