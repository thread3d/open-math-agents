import OMAReductions.R_oeis_a247225_R1
import Mathlib

open OMA.S_oeis_a247225

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a247225_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 1 < m → (¬ ∃ p e : ℕ, p.Prime ∧ m = p^e) → (∀ i, 1 ≤ i → a i ≠ m) → m = 2 → ∀ N, ∃ i ≥ N, Nat.Coprime m (a i) ∧ Nat.Coprime m (a (i+1))
def H2 : Prop := ∀ m : ℕ, 1 < m → (¬ ∃ p e : ℕ, p.Prime ∧ m = p^e) → (∀ i, 1 ≤ i → a i ≠ m) → m ≠ 2 → ∀ N, ∃ i ≥ N, Nat.Coprime m (a i) ∧ Nat.Coprime m (a (i+1))
theorem main : H1 → H2 → OMA.R_oeis_a247225_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  by_cases h : m = 2
  · exact hA m h1 h2 h3 h
  · exact hB m h1 h2 h3 h
end OMA.R_oeis_a247225_R1_H1_R1
