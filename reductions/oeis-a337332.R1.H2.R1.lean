import OMAReductions.R_oeis_a337332_R1
import Mathlib

open OMA.S_oeis_a337332

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a337332_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 0 < n → n = 1 → 0 < ∑ k ∈ Finset.range n, (-1 : ℤ) ^ k * (4 * k + 1) * 48 ^ (n - 1 - k) * a k
def H2 : Prop := ∀ n : ℕ, 0 < n → n ≠ 1 → 0 < ∑ k ∈ Finset.range n, (-1 : ℤ) ^ k * (4 * k + 1) * 48 ^ (n - 1 - k) * a k
theorem main : H1 → H2 → OMA.R_oeis_a337332_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a337332_R1_H2_R1
