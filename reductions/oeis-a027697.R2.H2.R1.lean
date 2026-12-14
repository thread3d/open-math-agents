import OMAReductions.R_oeis_a027697_R2
import Mathlib

open Filter OMA.S_oeis_a027697

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a027697_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 30 < n → 1 ≤ n → n ≠ 2 → n = 31 → odious n < evil n
def H2 : Prop := ∀ n : ℕ, 30 < n → 1 ≤ n → n ≠ 2 → n ≠ 31 → odious n < evil n
theorem main : H1 → H2 → OMA.R_oeis_a027697_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 31
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a027697_R2_H2_R1
