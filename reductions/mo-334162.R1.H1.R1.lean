import OMAReductions.R_mo_334162_R1
import Mathlib

open MeasureTheory Metric Set
open scoped BigOperators ENNReal NNReal Function
open OMA.S_mo_334162

/-! Split at the least admissible value. -/

namespace OMA.R_mo_334162_R1_H1_R1

def H1 : Prop := ∀ d : ℕ, 0 < d → d = 1 → ∃ C : ℝ, 0 < C ∧ weakBound d C
def H2 : Prop := ∀ d : ℕ, 0 < d → d ≠ 1 → ∃ C : ℝ, 0 < C ∧ weakBound d C
theorem main : H1 → H2 → OMA.R_mo_334162_R1.H1 := by
  intro hA hB d
  intro h1
  by_cases h : d = 1
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_mo_334162_R1_H1_R1
