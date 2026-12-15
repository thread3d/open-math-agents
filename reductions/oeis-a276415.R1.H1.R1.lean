import OMAReductions.R_oeis_a276415_R1
import Mathlib

open OMA.S_oeis_a276415

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a276415_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n ≤ 10000 → n = 1 → ((1 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({2, 9, 10, 16, 17, 36, 52, 502} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≤ 10000 → n ≠ 1 → ((1 < n → 0 < a n) ∧ (a n = 1 → n ∈ ({2, 9, 10, 16, 17, 36, 52, 502} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a276415_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a276415_R1_H1_R1
