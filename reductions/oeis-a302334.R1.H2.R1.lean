import OMAReductions.R_oeis_a302334_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a302334_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → (OMA.S_oeis_a302334.a (n + 2) : ℤ) - 2 * (OMA.S_oeis_a302334.a (n + 1) : ℤ) + (OMA.S_oeis_a302334.a n : ℤ) ≤ 2
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → (OMA.S_oeis_a302334.a (n + 2) : ℤ) - 2 * (OMA.S_oeis_a302334.a (n + 1) : ℤ) + (OMA.S_oeis_a302334.a n : ℤ) ≤ 2
theorem main : H1 → H2 → OMA.R_oeis_a302334_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a302334_R1_H2_R1
