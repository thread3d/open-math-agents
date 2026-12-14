import OMAReductions.R_oeis_a354499_R1_H1_R1
import Mathlib

open OMA.S_oeis_a354499

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a354499_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 400 < n → n ≤ 2000 → n = 401 → a n ≤ 18
def H2 : Prop := ∀ n : ℕ, 400 < n → n ≤ 2000 → n ≠ 401 → a n ≤ 18
theorem main : H1 → H2 → OMA.R_oeis_a354499_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 401
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a354499_R1_H1_R1_H1_R1
