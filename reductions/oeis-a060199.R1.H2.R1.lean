import OMAReductions.R_oeis_a060199_R1
import Mathlib

open OMA.S_oeis_a060199

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a060199_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000 < n → n = 1001 → 4 ≤ ((Finset.Ioo (n ^ 3) ((n + 1) ^ 3)).filter Nat.Prime).card
def H2 : Prop := ∀ n : ℕ, 1000 < n → n ≠ 1001 → 4 ≤ ((Finset.Ioo (n ^ 3) ((n + 1) ^ 3)).filter Nat.Prime).card
theorem main : H1 → H2 → OMA.R_oeis_a060199_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a060199_R1_H2_R1
