import OMAReductions.R_oeis_a348511_R1_H1_R1
import Mathlib

open OMA.S_oeis_a348511

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a348511_R1_H1_R1_H3_R1

def H1 : Prop := ∀ u : ℕ, 0 < u → (∀ p : ℕ, p.Prime → p ≤ 97 → ¬p ∣ 98*u-1) → ¬(98*u-1).Prime → (∀ b e : ℕ, 2 ≤ e → b^e ≠ 98*u-1) → u = 1 → primeShift (98*u-1) ≠ 100*u-1
def H2 : Prop := ∀ u : ℕ, 0 < u → (∀ p : ℕ, p.Prime → p ≤ 97 → ¬p ∣ 98*u-1) → ¬(98*u-1).Prime → (∀ b e : ℕ, 2 ≤ e → b^e ≠ 98*u-1) → u ≠ 1 → primeShift (98*u-1) ≠ 100*u-1
theorem main : H1 → H2 → OMA.R_oeis_a348511_R1_H1_R1.H3 := by
  intro hA hB u
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : u = 1
  · exact hA u h1 h2 h3 h4 h
  · exact hB u h1 h2 h3 h4 h
end OMA.R_oeis_a348511_R1_H1_R1_H3_R1
