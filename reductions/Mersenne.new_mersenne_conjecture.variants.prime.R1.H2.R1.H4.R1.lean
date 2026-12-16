import OMAReductions.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1
import Mathlib

open Mersenne

/-! Split at the least admissible value. -/

namespace OMA.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1_H4_R1

def H1 : Prop := ∀ k : ℕ, 9 ≤ k → k % 6 ≠ 2 → k % 5 ≠ 4 → ((4 : ℕ) ^ k - 3).Prime → ¬ (2 * (4 ^ k - 3) + 1).Prime → k = 9 → ((mersenne (4 ^ k - 3)).Prime ↔ Nat.GivesWagstaffPrime (4 ^ k - 3))
def H2 : Prop := ∀ k : ℕ, 9 ≤ k → k % 6 ≠ 2 → k % 5 ≠ 4 → ((4 : ℕ) ^ k - 3).Prime → ¬ (2 * (4 ^ k - 3) + 1).Prime → k ≠ 9 → ((mersenne (4 ^ k - 3)).Prime ↔ Nat.GivesWagstaffPrime (4 ^ k - 3))
theorem main : H1 → H2 → OMA.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1.H4 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : k = 9
  · exact hA k h1 h2 h3 h4 h5 h
  · exact hB k h1 h2 h3 h4 h5 h
end OMA.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1_H4_R1
