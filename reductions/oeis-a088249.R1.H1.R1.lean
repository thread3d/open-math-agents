import OMAReductions.R_oeis_a088249_R1
import Mathlib

open OMA.S_oeis_a088249

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a088249_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → n ≠ 3 → msd10 (nthPrime n) ∈ ({2, 4, 5, 6, 8} : Finset ℕ) → n = 2 → ¬ ∃ p : ℕ, IsPalindromicPrimeStartingWith (nthPrime n) p
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → n ≠ 3 → msd10 (nthPrime n) ∈ ({2, 4, 5, 6, 8} : Finset ℕ) → n ≠ 2 → ¬ ∃ p : ℕ, IsPalindromicPrimeStartingWith (nthPrime n) p
theorem main : H1 → H2 → OMA.R_oeis_a088249_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a088249_R1_H1_R1
