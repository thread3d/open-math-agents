import OMAReductions.R_oeis_a085331_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a085331_R1_H1_R1

def H1 : Prop := ∀ j : ℕ, 1 ≤ j → j = 1 → Nat.ofDigits 10 (Nat.digits 10 (2 * (10 ^ j - 4))).reverse = 3 * (10 ^ j - 3)
def H2 : Prop := ∀ j : ℕ, 1 ≤ j → j ≠ 1 → Nat.ofDigits 10 (Nat.digits 10 (2 * (10 ^ j - 4))).reverse = 3 * (10 ^ j - 3)
theorem main : H1 → H2 → OMA.R_oeis_a085331_R1.H1 := by
  intro hA hB j
  intro h1
  by_cases h : j = 1
  · exact hA j h1 h
  · exact hB j h1 h
end OMA.R_oeis_a085331_R1_H1_R1
