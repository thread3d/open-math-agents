import OMAReductions.R_oeis_a262982_R2
import Mathlib

open OMA.S_oeis_a262982

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a262982_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 1<n → n≤1000000 → n = 2 → (0 < a n ∧ (a n = 1 → n ∈ ({2, 6, 20, 26, 40, 82, 89, 105, 305, 416, 470, 725, 6135, 25430, 90285} : Finset ℕ)))
def H2 : Prop := ∀ n : ℕ, 1<n → n≤1000000 → n ≠ 2 → (0 < a n ∧ (a n = 1 → n ∈ ({2, 6, 20, 26, 40, 82, 89, 105, 305, 416, 470, 725, 6135, 25430, 90285} : Finset ℕ)))
theorem main : H1 → H2 → OMA.R_oeis_a262982_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 2
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a262982_R2_H1_R1
