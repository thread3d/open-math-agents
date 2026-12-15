import OMAReductions.R_oeis_a241658_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a241658_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n ≤ 1000 → n = 1 → (¬ OMA.S_oeis_a241658.IsSumTwoSemiprimes n ↔ n ∈ ({1, 2, 3, 4, 5, 6, 7, 9, 11, 17, 22, 33} : Finset ℕ))
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≤ 1000 → n ≠ 1 → (¬ OMA.S_oeis_a241658.IsSumTwoSemiprimes n ↔ n ∈ ({1, 2, 3, 4, 5, 6, 7, 9, 11, 17, 22, 33} : Finset ℕ))
theorem main : H1 → H2 → OMA.R_oeis_a241658_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a241658_R1_H1_R1
