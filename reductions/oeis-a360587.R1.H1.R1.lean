import OMAReductions.R_oeis_a360587_R1
import Mathlib

open OMA.S_oeis_a360587

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a360587_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 1 ≤ k → k ≤ 40 → k = 1 → 2 ∈ Nat.digits 10 (∏ i ∈ Finset.range 31, (k + i))
def H2 : Prop := ∀ k : ℕ, 1 ≤ k → k ≤ 40 → k ≠ 1 → 2 ∈ Nat.digits 10 (∏ i ∈ Finset.range 31, (k + i))
theorem main : H1 → H2 → OMA.R_oeis_a360587_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a360587_R1_H1_R1
