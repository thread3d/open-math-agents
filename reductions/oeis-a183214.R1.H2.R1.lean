import OMAReductions.R_oeis_a183214_R1
import Mathlib

open OMA.S_oeis_a183214

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a183214_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 10000 < n → (∃ k, Rep n k) → n = 10001 → ∃ k, k ≤ 8 ∧ Rep n k
def H2 : Prop := ∀ n : ℕ, 10000 < n → (∃ k, Rep n k) → n ≠ 10001 → ∃ k, k ≤ 8 ∧ Rep n k
theorem main : H1 → H2 → OMA.R_oeis_a183214_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 10001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a183214_R1_H2_R1
