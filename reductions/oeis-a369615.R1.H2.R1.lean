import OMAReductions.R_oeis_a369615_R1
import Mathlib

open OMA.S_oeis_a369615

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a369615_R1_H2_R1

def H1 : Prop := ∀ a : ℕ, 19 ≤ a → (a % 4 = 1 ∨ a % 4 = 2) → a = 21 → ¬ (IsPrimePow (3 * 2 ^ a + 1) ∧ (3 * 2 ^ (a - 1) + 1).Prime)
def H2 : Prop := ∀ a : ℕ, 19 ≤ a → (a % 4 = 1 ∨ a % 4 = 2) → a ≠ 21 → ¬ (IsPrimePow (3 * 2 ^ a + 1) ∧ (3 * 2 ^ (a - 1) + 1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a369615_R1.H2 := by
  intro hA hB a
  intro h1
  intro h2
  by_cases h : a = 21
  · exact hA a h1 h2 h
  · exact hB a h1 h2 h
end OMA.R_oeis_a369615_R1_H2_R1
