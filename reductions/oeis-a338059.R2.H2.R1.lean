import OMAReductions.R_oeis_a338059_R2
import Mathlib

open OMA.S_oeis_a338059

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a338059_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → ¬ IsPrimePow m → m = 2 → ∃ n, 1 ≤ n ∧ W n = m
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → ¬ IsPrimePow m → m ≠ 2 → ∃ n, 1 ≤ n ∧ W n = m
theorem main : H1 → H2 → OMA.R_oeis_a338059_R2.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 2
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a338059_R2_H2_R1
