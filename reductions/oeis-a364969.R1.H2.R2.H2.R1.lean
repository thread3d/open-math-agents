import OMAReductions.R_oeis_a364969_R1_H2_R2
import Mathlib

open OMA.S_oeis_a364969

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a364969_R1_H2_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 31 < n → n % 2 ≠ 0 → n = 32 → a n ≠ 2
def H2 : Prop := ∀ n : ℕ, 31 < n → n % 2 ≠ 0 → n ≠ 32 → a n ≠ 2
theorem main : H1 → H2 → OMA.R_oeis_a364969_R1_H2_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 32
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a364969_R1_H2_R2_H2_R1
