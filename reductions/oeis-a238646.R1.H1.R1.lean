import OMAReductions.R_oeis_a238646_R1
import Mathlib

open OMA.S_oeis_a238646

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a238646_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 100 → n = 1 → (3 < n → 0 < a n) ∧ (a n = 1 ↔ n ∈ ([4, 10, 12, 14, 16, 24, 36] : List ℕ))
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 100 → n ≠ 1 → (3 < n → 0 < a n) ∧ (a n = 1 ↔ n ∈ ([4, 10, 12, 14, 16, 24, 36] : List ℕ))
theorem main : H1 → H2 → OMA.R_oeis_a238646_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a238646_R1_H1_R1
