import OMAReductions.R_oeis_a326042_R1
import Mathlib

open OMA.S_oeis_a326042

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a326042_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 5000 < n → a n = n → n = 5001 → n = 1
def H2 : Prop := ∀ n : ℕ, 5000 < n → a n = n → n ≠ 5001 → n = 1
theorem main : H1 → H2 → OMA.R_oeis_a326042_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 5001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a326042_R1_H2_R1
