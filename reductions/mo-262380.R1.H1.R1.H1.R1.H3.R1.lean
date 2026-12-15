import OMAReductions.R_mo_262380_R1_H1_R1_H1_R1
import Mathlib

open Finset Polynomial

/-! Split at the least admissible value. -/

namespace OMA.R_mo_262380_R1_H1_R1_H1_R1_H3_R1

def H1 : Prop := ∀ u : ℕ, Odd u → 7≤u → u = 7 → ¬cyclotomic u (ZMod 2) ∣ X*(∑ n ∈ range (u), ∏ j ∈ Icc 1 n, (X : (ZMod 2)[X])*(1+X^j)^2)-1
def H2 : Prop := ∀ u : ℕ, Odd u → 7≤u → u ≠ 7 → ¬cyclotomic u (ZMod 2) ∣ X*(∑ n ∈ range (u), ∏ j ∈ Icc 1 n, (X : (ZMod 2)[X])*(1+X^j)^2)-1
theorem main : H1 → H2 → OMA.R_mo_262380_R1_H1_R1_H1_R1.H3 := by
  intro hA hB u
  intro h1
  intro h2
  by_cases h : u = 7
  · exact hA u h1 h2 h
  · exact hB u h1 h2 h
end OMA.R_mo_262380_R1_H1_R1_H1_R1_H3_R1
