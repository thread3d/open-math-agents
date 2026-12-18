import OMAReductions.R_oeis_a174326_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a174326_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 3 ≤ k → k ≤ 5 → k = 3 → ¬ (3 ^ (2 ^ k) + 2 ^ (2 ^ k)).Prime
def H2 : Prop := ∀ k : ℕ, 3 ≤ k → k ≤ 5 → k ≠ 3 → ¬ (3 ^ (2 ^ k) + 2 ^ (2 ^ k)).Prime
theorem main : H1 → H2 → OMA.R_oeis_a174326_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 3
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a174326_R1_H1_R1
