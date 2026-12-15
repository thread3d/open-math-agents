import OMAReductions.R_oeis_a093504_R1_H2_R2
import Mathlib

open OMA.S_oeis_a093504

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a093504_R1_H2_R2_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 500000 ≤ p → p = 500000 → ∃ q : ℕ, q.Prime ∧ p < q ∧ (q : ℝ) ≤ (p : ℝ) + 2*(Real.log (p : ℝ))^2
def H2 : Prop := ∀ p : ℕ, p.Prime → 500000 ≤ p → p ≠ 500000 → ∃ q : ℕ, q.Prime ∧ p < q ∧ (q : ℝ) ≤ (p : ℝ) + 2*(Real.log (p : ℝ))^2
theorem main : H1 → H2 → OMA.R_oeis_a093504_R1_H2_R2.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 500000
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a093504_R1_H2_R2_H1_R1
