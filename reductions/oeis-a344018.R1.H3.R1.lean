import OMAReductions.R_oeis_a344018_R1
import Mathlib

open OMA.S_oeis_a344018

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a344018_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 15 ≤ k → k = 15 → (T (k - 6) k : ℤ) = L k - 16 * A346018 k 5 - 4 * Nat.gcd k 2 - 2 * Nat.gcd k 3 + 48
def H2 : Prop := ∀ k : ℕ, 15 ≤ k → k ≠ 15 → (T (k - 6) k : ℤ) = L k - 16 * A346018 k 5 - 4 * Nat.gcd k 2 - 2 * Nat.gcd k 3 + 48
theorem main : H1 → H2 → OMA.R_oeis_a344018_R1.H3 := by
  intro hA hB k
  intro h1
  by_cases h : k = 15
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a344018_R1_H3_R1
