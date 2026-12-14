import OMAReductions.R_oeis_a378233_R1
import Mathlib

open OMA.S_oeis_a378233
open OMA.S_oeis_a378233 PrimeGap378233

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a378233_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m = 1 → ∀ N : ℕ, ∃ j > N, m ∣ a j
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≠ 1 → ∀ N : ℕ, ∃ j > N, m ∣ a j
theorem main : H1 → H2 → OMA.R_oeis_a378233_R1.H1 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_oeis_a378233_R1_H1_R1
