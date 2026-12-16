import OMAReductions.R_mse_997604_R1
import Mathlib

open Finset

/-! Split at the least admissible value. -/

namespace OMA.R_mse_997604_R1_H2_R1

def H1 : Prop := ∀ x : ℕ, 8000000000 ≤ x → x = 8000000000 → (∑ p ∈ (Finset.Icc 1 x).filter (fun p : ℕ => p.Prime ∧ p%5=2), Real.log p) ≤ (x:ℝ)/4 + x/(160*Real.log x)
def H2 : Prop := ∀ x : ℕ, 8000000000 ≤ x → x ≠ 8000000000 → (∑ p ∈ (Finset.Icc 1 x).filter (fun p : ℕ => p.Prime ∧ p%5=2), Real.log p) ≤ (x:ℝ)/4 + x/(160*Real.log x)
theorem main : H1 → H2 → OMA.R_mse_997604_R1.H2 := by
  intro hA hB x
  intro h1
  by_cases h : x = 8000000000
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_mse_997604_R1_H2_R1
