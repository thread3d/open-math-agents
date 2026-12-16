import OMAReductions.R_Arxiv_2607_05739_tan_arctan_sum_not_integer_R1
import Mathlib

open Arxiv.«2607.05739»
open Polynomial
open scoped QuadraticAlgebra

/-! Split at the least admissible value. -/

namespace OMA.R_Arxiv_2607_05739_tan_arctan_sum_not_integer_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 5 ≤ n → n ≤ 1000000 → n = 5 → ¬ IsIntegerValue n
def H2 : Prop := ∀ n : ℕ, 5 ≤ n → n ≤ 1000000 → n ≠ 5 → ¬ IsIntegerValue n
theorem main : H1 → H2 → OMA.R_Arxiv_2607_05739_tan_arctan_sum_not_integer_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_Arxiv_2607_05739_tan_arctan_sum_not_integer_R1_H1_R1
