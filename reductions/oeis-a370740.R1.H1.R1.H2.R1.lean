import OMAReductions.R_oeis_a370740_R1_H1_R1
import Mathlib

open OMA.S_oeis_a370740
open OMA.S_oeis_a370740 PrimorialGreedy

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a370740_R1_H1_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p = 3 → ∀ B : ℕ, ∃ i e : ℕ, 1 ≤ i ∧ 1 ≤ e ∧ B < p ^ e ∧ a i = p ^ e
def H2 : Prop := ∀ p : ℕ, p.Prime → 2 < p → p ≠ 3 → ∀ B : ℕ, ∃ i e : ℕ, 1 ≤ i ∧ 1 ≤ e ∧ B < p ^ e ∧ a i = p ^ e
theorem main : H1 → H2 → OMA.R_oeis_a370740_R1_H1_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 3
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a370740_R1_H1_R1_H2_R1
