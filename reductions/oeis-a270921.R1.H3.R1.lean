import OMAReductions.R_oeis_a270921_R1
import Mathlib

open Finset
open scoped BigOperators
open OMA.S_oeis_a270921

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a270921_R1_H3_R1

def H1 : Prop := ∀ n : ℕ, 20087 < n → n = 20088 → (4 : ℤ) ≤ ∑ z ∈ (range (n + 1)).filter (fun z ↦ z ^ 4 ≤ n), ∑ d ∈ (120 * (n + z ^ 4) + 43).divisors, jacobiSym (-120) d
def H2 : Prop := ∀ n : ℕ, 20087 < n → n ≠ 20088 → (4 : ℤ) ≤ ∑ z ∈ (range (n + 1)).filter (fun z ↦ z ^ 4 ≤ n), ∑ d ∈ (120 * (n + z ^ 4) + 43).divisors, jacobiSym (-120) d
theorem main : H1 → H2 → OMA.R_oeis_a270921_R1.H3 := by
  intro hA hB n
  intro h1
  by_cases h : n = 20088
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a270921_R1_H3_R1
