import OMAReductions.R_OeisA245212_conjecture_R1_H1_R1_H2_R1_H1_R2
import Mathlib

open Nat
open Finset
open Nat Finset ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA245212_conjecture_R1_H1_R1_H2_R1_H1_R2_H3_R1

def H1 : Prop := ∀ n : ℕ, Odd n → ¬3∣n → 7≤n.primeFactors.card → 2*n.totient<n → n = 2 → OeisA245212.a n ≠ (σ 1 n : ℤ)
def H2 : Prop := ∀ n : ℕ, Odd n → ¬3∣n → 7≤n.primeFactors.card → 2*n.totient<n → n ≠ 2 → OeisA245212.a n ≠ (σ 1 n : ℤ)
theorem main : H1 → H2 → OMA.R_OeisA245212_conjecture_R1_H1_R1_H2_R1_H1_R2.H3 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 2
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_OeisA245212_conjecture_R1_H1_R1_H2_R1_H1_R2_H3_R1
