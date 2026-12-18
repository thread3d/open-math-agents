import OMAReductions.R_oeis_a109326_R1_H1_R1
import Mathlib

open OMA.S_oeis_a109326

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a109326_R1_H1_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 2 < n → n = 3 → 0 < (∑ k ∈ Finset.range (n - 2), 10 ^ (2 ^ k + 1)) + n - 82
def H2 : Prop := ∀ n : ℕ, 2 < n → n ≠ 3 → 0 < (∑ k ∈ Finset.range (n - 2), 10 ^ (2 ^ k + 1)) + n - 82
theorem main : H1 → H2 → OMA.R_oeis_a109326_R1_H1_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a109326_R1_H1_R1_H1_R1
