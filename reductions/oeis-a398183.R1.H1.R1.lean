import OMAReductions.R_oeis_a398183_R1
import Mathlib

open OMA.S_oeis_a398183

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a398183_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, n ≤ 200 → 3 ≤ n → n = 3 → ((¬ ∃ p q : ℕ, p < q ∧ hasGoldbachPartner n p ∧ hasGoldbachPartner n q) ↔ n = 3 ∨ n = 4 ∨ n = 6)
def H2 : Prop := ∀ n : ℕ, n ≤ 200 → 3 ≤ n → n ≠ 3 → ((¬ ∃ p q : ℕ, p < q ∧ hasGoldbachPartner n p ∧ hasGoldbachPartner n q) ↔ n = 3 ∨ n = 4 ∨ n = 6)
theorem main : H1 → H2 → OMA.R_oeis_a398183_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 3
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a398183_R1_H1_R1
