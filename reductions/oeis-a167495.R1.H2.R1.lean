import OMAReductions.R_oeis_a167495_R1
import Mathlib

open OMA.S_oeis_a167495

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a167495_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000 < n → (∀ m : ℕ, 1 ≤ m → m < n → d m < d n) → 3 < d n → n = 3001 → (d n).Prime ∧ (d n - 2).Prime
def H2 : Prop := ∀ n : ℕ, 3000 < n → (∀ m : ℕ, 1 ≤ m → m < n → d m < d n) → 3 < d n → n ≠ 3001 → (d n).Prime ∧ (d n - 2).Prime
theorem main : H1 → H2 → OMA.R_oeis_a167495_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 3001
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a167495_R1_H2_R1
