import OMAReductions.R_oeis_a085298_R1
import Mathlib

open OMA.S_oeis_a085298

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a085298_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 19 < p → p = 23 → ∃ x : ℕ, 1 ≤ x ∧ (rev10 (p ^ x)).Prime
def H2 : Prop := ∀ p : ℕ, p.Prime → 19 < p → p ≠ 23 → ∃ x : ℕ, 1 ≤ x ∧ (rev10 (p ^ x)).Prime
theorem main : H1 → H2 → OMA.R_oeis_a085298_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 23
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a085298_R1_H2_R1
