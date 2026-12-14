import OMAReductions.R_oeis_a338059_R1_H2_R1
import Mathlib

open OMA.S_oeis_a338059

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a338059_R1_H2_R1_H1_R1

def H1 : Prop := ∀ v : ℕ, 0 < v → ¬ IsPrimePow v → v = 1 → ∃ i : ℕ, 0 < i ∧ W i = v
def H2 : Prop := ∀ v : ℕ, 0 < v → ¬ IsPrimePow v → v ≠ 1 → ∃ i : ℕ, 0 < i ∧ W i = v
theorem main : H1 → H2 → OMA.R_oeis_a338059_R1_H2_R1.H1 := by
  intro hA hB v
  intro h1
  intro h2
  by_cases h : v = 1
  · exact hA v h1 h2 h
  · exact hB v h1 h2 h
end OMA.R_oeis_a338059_R1_H2_R1_H1_R1
