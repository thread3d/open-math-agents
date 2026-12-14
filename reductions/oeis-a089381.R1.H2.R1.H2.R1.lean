import OMAReductions.R_oeis_a089381_R1_H2_R1
import Mathlib

open OMA.S_oeis_a089381

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a089381_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 180 < k → k = 181 → ∃ i p : ℕ, 0 < p ∧ P^[i + p] k = P^[i] k
def H2 : Prop := ∀ k : ℕ, 180 < k → k ≠ 181 → ∃ i p : ℕ, 0 < p ∧ P^[i + p] k = P^[i] k
theorem main : H1 → H2 → OMA.R_oeis_a089381_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 181
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a089381_R1_H2_R1_H2_R1
