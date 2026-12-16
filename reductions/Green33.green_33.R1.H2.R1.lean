import OMAReductions.R_Green33_green_33_R1
import Mathlib

open Filter
open scoped Pointwise

/-! Split at the least admissible value. -/

namespace OMA.R_Green33_green_33_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 0 < k → k = 1 → ∀ Q : ℕ, ∃ q : ℕ+, Q ≤ (q : ℕ) ∧ ∃ A : Finset (ZMod q), A + A = Finset.univ ∧ (k : ℤ) * |(A.card : ℤ) ^ 2 - 2 * ((q : ℕ) : ℤ)| ≤ ((q : ℕ) : ℤ)
def H2 : Prop := ∀ k : ℕ, 0 < k → k ≠ 1 → ∀ Q : ℕ, ∃ q : ℕ+, Q ≤ (q : ℕ) ∧ ∃ A : Finset (ZMod q), A + A = Finset.univ ∧ (k : ℤ) * |(A.card : ℤ) ^ 2 - 2 * ((q : ℕ) : ℤ)| ≤ ((q : ℕ) : ℤ)
theorem main : H1 → H2 → OMA.R_Green33_green_33_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 1
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_Green33_green_33_R1_H2_R1
