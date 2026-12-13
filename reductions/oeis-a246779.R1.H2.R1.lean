import OMAReductions.R_oeis_a246779_R1
import Mathlib

open OMA.S_oeis_a246779
open OMA.S_oeis_a246779
open OMA.S_oeis_a246779

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a246779_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 2≤k → 40<b k → k = 2 → ∃ j : ℕ, 2≤j ∧ j<k ∧ b k ≤ b j+1
def H2 : Prop := ∀ k : ℕ, 2≤k → 40<b k → k ≠ 2 → ∃ j : ℕ, 2≤j ∧ j<k ∧ b k ≤ b j+1
theorem main : H1 → H2 → OMA.R_oeis_a246779_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 2
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a246779_R1_H2_R1
