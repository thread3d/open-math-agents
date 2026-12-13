import OMAReductions.R_oeis_a117054_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a117054_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 35000 < n → n = 35001 → 0 < OMA.S_oeis_a117054.a (2 * n + 1)
def H2 : Prop := ∀ n : ℕ, 35000 < n → n ≠ 35001 → 0 < OMA.S_oeis_a117054.a (2 * n + 1)
theorem main : H1 → H2 → OMA.R_oeis_a117054_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 35001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a117054_R1_H2_R1
