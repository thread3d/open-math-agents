import OMAReductions.R_oeis_a324296_R2
import Mathlib

open OMA.S_oeis_a324296

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a324296_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 2≤n → n = 2 → ∃ k : ℕ, 1≤k ∧ k≤22 ∧ HasRepeat (n^k)
def H2 : Prop := ∀ n : ℕ, 2≤n → n ≠ 2 → ∃ k : ℕ, 1≤k ∧ k≤22 ∧ HasRepeat (n^k)
theorem main : H1 → H2 → OMA.R_oeis_a324296_R2.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 2
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a324296_R2_H1_R1
