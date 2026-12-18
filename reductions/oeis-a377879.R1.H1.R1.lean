import OMAReductions.R_oeis_a377879_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a377879_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, Odd m → 3 ≤ m → ¬ m.Prime → m = 9 → ∑ d ∈ (m ^ 2).divisors, d ≠ 2 * m ^ 2 - 1
def H2 : Prop := ∀ m : ℕ, Odd m → 3 ≤ m → ¬ m.Prime → m ≠ 9 → ∑ d ∈ (m ^ 2).divisors, d ≠ 2 * m ^ 2 - 1
theorem main : H1 → H2 → OMA.R_oeis_a377879_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 9
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_oeis_a377879_R1_H1_R1
