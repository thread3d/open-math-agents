import OMAReductions.R_oeis_a087200_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a087200_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → 1 < OMA.S_oeis_a087200.firstM n ∧ ∃ m : ℕ, OMA.S_oeis_a087200.firstM n < m ∧ (OMA.S_oeis_a087200.primorial n + m).Prime
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → 1 < OMA.S_oeis_a087200.firstM n ∧ ∃ m : ℕ, OMA.S_oeis_a087200.firstM n < m ∧ (OMA.S_oeis_a087200.primorial n + m).Prime
theorem main : H1 → H2 → OMA.R_oeis_a087200_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a087200_R2_H1_R1
