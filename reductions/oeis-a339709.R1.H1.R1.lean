import OMAReductions.R_oeis_a339709_R1
import Mathlib

open OMA.S_oeis_a339709

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a339709_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k ≤ 5000 → k = 1 → dec (2 * k) ≠ 12
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≤ 5000 → k ≠ 1 → dec (2 * k) ≠ 12
theorem main : H1 → H2 → OMA.R_oeis_a339709_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a339709_R1_H1_R1
