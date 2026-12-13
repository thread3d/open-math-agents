import OMAReductions.R_oeis_a216217_R1
import Mathlib

open OMA.S_oeis_a216217

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a216217_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 40 < n → n = 41 → ((¬ ∃ k : ℕ, 1 ≤ k ∧ IsTwinPair n k) ↔ n = 5)
def H2 : Prop := ∀ n : ℕ, 40 < n → n ≠ 41 → ((¬ ∃ k : ℕ, 1 ≤ k ∧ IsTwinPair n k) ↔ n = 5)
theorem main : H1 → H2 → OMA.R_oeis_a216217_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 41
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a216217_R1_H2_R1
