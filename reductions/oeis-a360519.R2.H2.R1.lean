import OMAReductions.R_oeis_a360519_R2
import Mathlib

open OMA.S_oeis_a360519
open OMA.S_oeis_a360519 ParallelA360519

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a360519_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 3 ≤ m.primeFactors.card → m = 1 → ∀ u : ℕ, ∃ n ≥ u, 1 < m.gcd (a (n+2)) ∧ m.Coprime (a (n+1)) ∧ ¬m.primeFactors ⊆ (a (n+2)).primeFactors
def H2 : Prop := ∀ m : ℕ, 3 ≤ m.primeFactors.card → m ≠ 1 → ∀ u : ℕ, ∃ n ≥ u, 1 < m.gcd (a (n+2)) ∧ m.Coprime (a (n+1)) ∧ ¬m.primeFactors ⊆ (a (n+2)).primeFactors
theorem main : H1 → H2 → OMA.R_oeis_a360519_R2.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a360519_R2_H2_R1
