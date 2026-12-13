import OMAReductions.R_oeis_a180493_R1
import Mathlib

open OMA.S_oeis_a180493

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a180493_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1 → (A180491 (prime n) ∣ (prime n).factorial ↔ n ∈ listed)
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1 → (A180491 (prime n) ∣ (prime n).factorial ↔ n ∈ listed)
theorem main : H1 → H2 → OMA.R_oeis_a180493_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a180493_R1_H2_R1
