import OMAReductions.R_oeis_a328418_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a328418_R1_H1_R1

def H1 : Prop := ∀ g : ℕ, 0 < g → g = 1 → ∃ x : ℕ, 0 < x ∧ (2 * (g * x) - 1).Prime
def H2 : Prop := ∀ g : ℕ, 0 < g → g ≠ 1 → ∃ x : ℕ, 0 < x ∧ (2 * (g * x) - 1).Prime
theorem main : H1 → H2 → OMA.R_oeis_a328418_R1.H1 := by
  intro hA hB g
  intro h1
  by_cases h : g = 1
  · exact hA g h1 h
  · exact hB g h1 h
end OMA.R_oeis_a328418_R1_H1_R1
