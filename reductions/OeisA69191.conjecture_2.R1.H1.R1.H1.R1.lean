import OMAReductions.R_OeisA69191_conjecture_2_R1_H1_R1
import Mathlib

open Polynomial
open scoped BigOperators
open OeisA69191

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA69191_conjecture_2_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 24 ≤ n → n = 24 → (primeMatrix ℚ n).det ≠ 0
def H2 : Prop := ∀ n : ℕ, 24 ≤ n → n ≠ 24 → (primeMatrix ℚ n).det ≠ 0
theorem main : H1 → H2 → OMA.R_OeisA69191_conjecture_2_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 24
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA69191_conjecture_2_R1_H1_R1_H1_R1
