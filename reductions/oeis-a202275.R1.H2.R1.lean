import OMAReductions.R_oeis_a202275_R1
import Mathlib

open OMA.S_oeis_a202275 ArithmeticFunction
open scoped Classical
open ArithmeticFunction Finset
open OMA.S_oeis_a202275 ArithmeticFunction Finset
open Finset
open OMA.S_oeis_a202275 ArithmeticFunction Krizek

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a202275_R1_H2_R1

def H1 : Prop := ∀ z : ℕ, 800 ≤ z → z = 800 → ((((Finset.Icc 1 z).filter (fun p => Nat.Prime p ∧ p % 4 = 1)).card : ℝ)) ≤ z/(2*Real.log z)*(1+5/(2*Real.log z))
def H2 : Prop := ∀ z : ℕ, 800 ≤ z → z ≠ 800 → ((((Finset.Icc 1 z).filter (fun p => Nat.Prime p ∧ p % 4 = 1)).card : ℝ)) ≤ z/(2*Real.log z)*(1+5/(2*Real.log z))
theorem main : H1 → H2 → OMA.R_oeis_a202275_R1.H2 := by
  intro hA hB z
  intro h1
  by_cases h : z = 800
  · exact hA z h1 h
  · exact hB z h1 h
end OMA.R_oeis_a202275_R1_H2_R1
