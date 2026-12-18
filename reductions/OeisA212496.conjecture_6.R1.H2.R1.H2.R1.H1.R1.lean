import OMAReductions.R_OeisA212496_conjecture_6_R1_H2_R1_H2_R1
import Mathlib

open scoped ArithmeticFunction.Omega
open ArithmeticFunction (liouville)

/-! Split at the least admissible value. -/

namespace OMA.R_OeisA212496_conjecture_6_R1_H2_R1_H2_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 1 ≤ m → m ≤ 750000000000000 → m = 1 → -(5/2 : ℝ) ≤ (OeisA212496.b m : ℝ) * Real.sqrt (m : ℝ)
def H2 : Prop := ∀ m : ℕ, 1 ≤ m → m ≤ 750000000000000 → m ≠ 1 → -(5/2 : ℝ) ≤ (OeisA212496.b m : ℝ) * Real.sqrt (m : ℝ)
theorem main : H1 → H2 → OMA.R_OeisA212496_conjecture_6_R1_H2_R1_H2_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 1
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_OeisA212496_conjecture_6_R1_H2_R1_H2_R1_H1_R1
