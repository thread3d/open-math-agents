import OMAReductions.R_oeis_a007917_R1
import Mathlib

open Finset
open OMA.S_oeis_a007917

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a007917_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → m = 2 → ∃ r ∈ Ioo (m * (m - 1)) (m ^ 2), r.Prime
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → m ≠ 2 → ∃ r ∈ Ioo (m * (m - 1)) (m ^ 2), r.Prime
theorem main : H1 → H2 → OMA.R_oeis_a007917_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 2
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a007917_R1_H1_R1
