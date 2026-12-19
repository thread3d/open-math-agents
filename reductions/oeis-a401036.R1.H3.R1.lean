import OMAReductions.R_oeis_a401036_R1
import Mathlib

open scoped BigOperators Classical

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a401036_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 5 ≤ n → n = 5 → Set.ncard {d : ℕ | 1 ≤ d ∧ d ≤ 2 ^ (2 * n + 1) - 2 ∧ OMA.S_oeis_a401036.IsAB (2 * n + 1) d ∧ d.Coprime (2 ^ (2 * n + 1) - 1)} = (2 * n + 1) * (2 * Nat.totient (2 * n + 1) + 2)
def H2 : Prop := ∀ n : ℕ, 5 ≤ n → n ≠ 5 → Set.ncard {d : ℕ | 1 ≤ d ∧ d ≤ 2 ^ (2 * n + 1) - 2 ∧ OMA.S_oeis_a401036.IsAB (2 * n + 1) d ∧ d.Coprime (2 ^ (2 * n + 1) - 1)} = (2 * n + 1) * (2 * Nat.totient (2 * n + 1) + 2)
theorem main : H1 → H2 → OMA.R_oeis_a401036_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 5
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a401036_R1_H3_R1
