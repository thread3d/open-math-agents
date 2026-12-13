import OMAReductions.R_oeis_a046040_R1
import Mathlib

open OMA.S_oeis_a046040

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a046040_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1290740 < n → n ≤ 10^16 → n = 1290741 → ∃ k < 6, IsSumOfPosCubes k n
def H2 : Prop := ∀ n : ℕ, 1290740 < n → n ≤ 10^16 → n ≠ 1290741 → ∃ k < 6, IsSumOfPosCubes k n
theorem main : H1 → H2 → OMA.R_oeis_a046040_R1.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1290741
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a046040_R1_H1_R1
