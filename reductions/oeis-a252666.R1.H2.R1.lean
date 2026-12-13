import OMAReductions.R_oeis_a252666_R1
import Mathlib

open OMA.S_oeis_a252666

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a252666_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 800 < n → n = 801 → ∃ k : ℕ, pr n ∣ s k
def H2 : Prop := ∀ n : ℕ, 800 < n → n ≠ 801 → ∃ k : ℕ, pr n ∣ s k
theorem main : H1 → H2 → OMA.R_oeis_a252666_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 801
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a252666_R1_H2_R1
