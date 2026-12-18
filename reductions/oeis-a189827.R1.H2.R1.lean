import OMAReductions.R_oeis_a189827_R1
import Mathlib

open Polynomial

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a189827_R1_H2_R1

def H1 : Prop := ∀ e : ℕ, 0 < e → e = 1 → ∀ B : ℕ, ∃ p : ℕ, B < p ∧ p.Prime ∧ (p ^ (2 * e) - 2).Prime
def H2 : Prop := ∀ e : ℕ, 0 < e → e ≠ 1 → ∀ B : ℕ, ∃ p : ℕ, B < p ∧ p.Prime ∧ (p ^ (2 * e) - 2).Prime
theorem main : H1 → H2 → OMA.R_oeis_a189827_R1.H2 := by
  intro hA hB e
  intro h1
  by_cases h : e = 1
  · exact hA e h1 h
  · exact hB e h1 h
end OMA.R_oeis_a189827_R1_H2_R1
