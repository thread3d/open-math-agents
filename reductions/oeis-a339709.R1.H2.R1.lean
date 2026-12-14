import OMAReductions.R_oeis_a339709_R1
import Mathlib

open OMA.S_oeis_a339709

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a339709_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 5000 < k → k = 5001 → dec (2 * k) ≠ 12
def H2 : Prop := ∀ k : ℕ, 5000 < k → k ≠ 5001 → dec (2 * k) ≠ 12
theorem main : H1 → H2 → OMA.R_oeis_a339709_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 5001
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a339709_R1_H2_R1
