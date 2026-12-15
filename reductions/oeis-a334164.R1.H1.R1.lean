import OMAReductions.R_oeis_a334164_R1
import Mathlib

open Filter OMA.S_oeis_a334164

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a334164_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → a (2 ^ n + 1) = 2 ∧ a (3 * 2 ^ (n+1) + 1) = 2 ^ n + 2 ∧ a (2 ^ (n+5) - 36) = 23 * 2 ^ n - 24
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → a (2 ^ n + 1) = 2 ∧ a (3 * 2 ^ (n+1) + 1) = 2 ^ n + 2 ∧ a (2 ^ (n+5) - 36) = 23 * 2 ^ n - 24
theorem main : H1 → H2 → OMA.R_oeis_a334164_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a334164_R1_H1_R1
