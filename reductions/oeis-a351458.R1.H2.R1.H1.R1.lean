import OMAReductions.R_oeis_a351458_R1_H2_R1
import Mathlib

open Finset
open OMA.S_oeis_a351458
open Finset OMA.S_oeis_a351458
open Finset OMA.S_oeis_a351458 SolverBDivisorSum

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a351458_R1_H2_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → sigma m=6*m → m = 1 → m%6≠1
def H2 : Prop := ∀ m : ℕ, 0 < m → sigma m=6*m → m ≠ 1 → m%6≠1
theorem main : H1 → H2 → OMA.R_oeis_a351458_R1_H2_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_oeis_a351458_R1_H2_R1_H1_R1
