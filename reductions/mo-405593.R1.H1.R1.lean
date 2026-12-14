import OMAReductions.R_mo_405593_R1
import Mathlib

open Finset Polynomial OMA.S_mo_405593
open Real Finset
open scoped BigOperators
open Polynomial Finset OMA.S_mo_405593

/-! Split at the least admissible value. -/

namespace OMA.R_mo_405593_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → ((erdosPoly n).map (algebraMap ℚ ℂ)).mahlerMeasure ≤ 2*n+1
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → ((erdosPoly n).map (algebraMap ℚ ℂ)).mahlerMeasure ≤ 2*n+1
theorem main : H1 → H2 → OMA.R_mo_405593_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_405593_R1_H1_R1
