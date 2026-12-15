import OMAReductions.R_mo_491563_R1_H3_R1
import Mathlib

open OMA.S_mo_491563
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_mo_491563_R1_H3_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 4 ≤ n → n = 4 → centralTrinomial (n + 1) ^ 2 ≤ centralTrinomial n * centralTrinomial (n + 2)
def H2 : Prop := ∀ n : ℕ, 4 ≤ n → n ≠ 4 → centralTrinomial (n + 1) ^ 2 ≤ centralTrinomial n * centralTrinomial (n + 2)
theorem main : H1 → H2 → OMA.R_mo_491563_R1_H3_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 4
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_mo_491563_R1_H3_R1_H2_R1
