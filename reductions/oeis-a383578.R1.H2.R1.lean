import OMAReductions.R_oeis_a383578_R1
import Mathlib

open OMA.S_oeis_a383578

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a383578_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 200 < n → n = 201 → smooth (pr n) ((pr n - 1).factorial + 1) = if n = 3 ∨ n = 6 ∨ n = 103 then pr n ^ 2 else pr n
def H2 : Prop := ∀ n : ℕ, 200 < n → n ≠ 201 → smooth (pr n) ((pr n - 1).factorial + 1) = if n = 3 ∨ n = 6 ∨ n = 103 then pr n ^ 2 else pr n
theorem main : H1 → H2 → OMA.R_oeis_a383578_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 201
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a383578_R1_H2_R1
