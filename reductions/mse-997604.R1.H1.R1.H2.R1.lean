import OMAReductions.R_mse_997604_R1_H1_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_mse_997604_R1_H1_R1_H2_R1

def H1 : Prop := ∀ q : ℕ, Nat.Prime q → 8000000000 ≤ q - 1 → q = 8000000001 → ((q - 1 : ℕ) : ℝ)/4 - (q - 1 : ℕ)/(160*Real.log (q - 1 : ℕ)) ≤ ∑ p ∈ (Icc 1 (q - 1)).filter (fun p : ℕ => p.Prime ∧ p%5=2), Real.log p
def H2 : Prop := ∀ q : ℕ, Nat.Prime q → 8000000000 ≤ q - 1 → q ≠ 8000000001 → ((q - 1 : ℕ) : ℝ)/4 - (q - 1 : ℕ)/(160*Real.log (q - 1 : ℕ)) ≤ ∑ p ∈ (Icc 1 (q - 1)).filter (fun p : ℕ => p.Prime ∧ p%5=2), Real.log p
theorem main : H1 → H2 → OMA.R_mse_997604_R1_H1_R1.H2 := by
  intro hA hB q
  intro h1
  intro h2
  by_cases h : q = 8000000001
  · exact hA q h1 h2 h
  · exact hB q h1 h2 h
end OMA.R_mse_997604_R1_H1_R1_H2_R1
