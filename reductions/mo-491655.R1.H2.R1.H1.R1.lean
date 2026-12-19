import OMAReductions.R_mo_491655_R1_H2_R1
import Mathlib

open Finset LaurentPolynomial AddMonoidAlgebra
open OMA.R_mo_491655_R1 (geom_newton geom_weighted choose_top choose_second central_half central_lower)
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_mo_491655_R1_H2_R1_H1_R1

def H1 : Prop := ∀ N : ℕ, 0 < N → N = 1 → (N : ℤ) ∣ ∑ n ∈ Finset.range N, ∑ i ∈ Finset.range (n + 1), ∑ j ∈ Finset.range (n + 1), (40 * (n : ℤ) + 14 - 10 * ((i : ℤ) + j)) * ((n.choose i ^ 2 * n.choose j ^ 2 * (i + j).choose i * 2 ^ (i + j) : ℕ) : ℤ)
def H2 : Prop := ∀ N : ℕ, 0 < N → N ≠ 1 → (N : ℤ) ∣ ∑ n ∈ Finset.range N, ∑ i ∈ Finset.range (n + 1), ∑ j ∈ Finset.range (n + 1), (40 * (n : ℤ) + 14 - 10 * ((i : ℤ) + j)) * ((n.choose i ^ 2 * n.choose j ^ 2 * (i + j).choose i * 2 ^ (i + j) : ℕ) : ℤ)
theorem main : H1 → H2 → OMA.R_mo_491655_R1_H2_R1.H1 := by
  intro hA hB N
  intro h1
  by_cases h : N = 1
  · exact hA N h1 h
  · exact hB N h1 h
end OMA.R_mo_491655_R1_H2_R1_H1_R1
