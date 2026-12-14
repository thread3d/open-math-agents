import OMAReductions.R_PerfectNumbers_odd_perfect_number_conjecture_R1_H2_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_PerfectNumbers_odd_perfect_number_conjecture_R1_H2_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, Nat.Perfect n → 7 ≤ Nat.minFac n → n = 1 → 15 ≤ n.primeFactors.card
def H2 : Prop := ∀ n : ℕ, Nat.Perfect n → 7 ≤ Nat.minFac n → n ≠ 1 → 15 ≤ n.primeFactors.card
theorem main : H1 → H2 → OMA.R_PerfectNumbers_odd_perfect_number_conjecture_R1_H2_R1_H2_R1_H2_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_PerfectNumbers_odd_perfect_number_conjecture_R1_H2_R1_H2_R1_H2_R1_H1_R1
