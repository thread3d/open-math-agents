import OMAReductions.R_oeis_a329107_R1_H1_R2
import Mathlib

open Polynomial Finset OMA.S_oeis_a329107
open Polynomial OMA.S_oeis_a329107
open OMA.S_oeis_a329107
open Finset OMA.S_oeis_a329107
open Polynomial
open Finset
open Polynomial Finset
open scoped BigOperators
open OMA.S_oeis_a329107 Finset

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a329107_R1_H1_R2_H1_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p = 7 → (p:ℤ) ∣ ∑ k ∈ range p, (840*(k:ℤ)+197)*(-1:ℤ)^k*486^(p-1-k)* T k 8 1*(T k 5 (-5)^2/5^k)
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 ≤ p → p ≠ 7 → (p:ℤ) ∣ ∑ k ∈ range p, (840*(k:ℤ)+197)*(-1:ℤ)^k*486^(p-1-k)* T k 8 1*(T k 5 (-5)^2/5^k)
theorem main : H1 → H2 → OMA.R_oeis_a329107_R1_H1_R2.H1 := by
  intro hA hB p
  intro h1
  intro h2
  by_cases h : p = 7
  · exact hA p h1 h2 h
  · exact hB p h1 h2 h
end OMA.R_oeis_a329107_R1_H1_R2_H1_R1
