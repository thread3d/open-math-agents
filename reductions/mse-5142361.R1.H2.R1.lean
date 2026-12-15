import OMAReductions.R_mse_5142361_R1
import Mathlib

open Finset
open OMA.S_mse_5142361

/-! Split at the least admissible value. -/

namespace OMA.R_mse_5142361_R1_H2_R1

def H1 : Prop := ∀ q : ℕ, q.Prime → 7 ≤ q → q = 7 → {p : ℕ | p.Prime ∧ q ∣ p - 1 ∧ ∃ k : ℕ, 1 < k ∧ k < p ∧ p ^ 2 ∣ ∑ i ∈ range q, k ^ i}.Finite
def H2 : Prop := ∀ q : ℕ, q.Prime → 7 ≤ q → q ≠ 7 → {p : ℕ | p.Prime ∧ q ∣ p - 1 ∧ ∃ k : ℕ, 1 < k ∧ k < p ∧ p ^ 2 ∣ ∑ i ∈ range q, k ^ i}.Finite
theorem main : H1 → H2 → OMA.R_mse_5142361_R1.H2 := by
  intro hA hB q
  intro h1
  intro h2
  by_cases h : q = 7
  · exact hA q h1 h2 h
  · exact hB q h1 h2 h
end OMA.R_mse_5142361_R1_H2_R1
