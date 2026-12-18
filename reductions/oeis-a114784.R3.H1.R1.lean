import OMAReductions.R_oeis_a114784_R3
import Mathlib

open OMA.S_oeis_a114784

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a114784_R3_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 3 → n = 1 → (HasPrime n ↔ (n ≠ 1 ∧ n ≠ 3))
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≤ 3 → n ≠ 1 → (HasPrime n ↔ (n ≠ 1 ∧ n ≠ 3))
theorem main : H1 → H2 → OMA.R_oeis_a114784_R3.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a114784_R3_H1_R1
