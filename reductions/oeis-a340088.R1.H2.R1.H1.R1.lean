import OMAReductions.R_oeis_a340088_R1_H2_R1
import Mathlib

open OMA.S_oeis_a340088

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a340088_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 2 ≤ n.primeFactors.card → (∑ p ∈ n.primeFactors, (n.factorization p).bitIndices.length) ≤ 5 → n = 1 → a n ≠ 1
def H2 : Prop := ∀ n : ℕ, Odd n → 2 ≤ n.primeFactors.card → (∑ p ∈ n.primeFactors, (n.factorization p).bitIndices.length) ≤ 5 → n ≠ 1 → a n ≠ 1
theorem main : H1 → H2 → OMA.R_oeis_a340088_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a340088_R1_H2_R1_H1_R1
