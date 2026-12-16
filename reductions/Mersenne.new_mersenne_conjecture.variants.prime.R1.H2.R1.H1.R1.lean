import OMAReductions.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1
import Mathlib

open Mersenne

/-! Split at the least admissible value. -/

namespace OMA.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 20 ≤ k → (Nat.fermatNumber k).Prime → ¬ (2 * Nat.fermatNumber k + 1).Prime → k = 20 → ((mersenne (Nat.fermatNumber k)).Prime ↔ Nat.GivesWagstaffPrime (Nat.fermatNumber k))
def H2 : Prop := ∀ k : ℕ, 20 ≤ k → (Nat.fermatNumber k).Prime → ¬ (2 * Nat.fermatNumber k + 1).Prime → k ≠ 20 → ((mersenne (Nat.fermatNumber k)).Prime ↔ Nat.GivesWagstaffPrime (Nat.fermatNumber k))
theorem main : H1 → H2 → OMA.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  by_cases h : k = 20
  · exact hA k h1 h2 h3 h
  · exact hB k h1 h2 h3 h
end OMA.R_Mersenne_new_mersenne_conjecture_variants_prime_R1_H2_R1_H1_R1
