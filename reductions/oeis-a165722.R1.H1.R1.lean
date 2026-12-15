import OMAReductions.R_oeis_a165722_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a165722_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 602 < k → k = 603 → 9 * ∑ j ∈ Finset.range (3 * k / 5), ((2 ^ (4 * k - (j + 1)) % 5 ^ (j + 1) : ℕ) : ℚ) / 5 ^ (j + 1) ≤ 3 * (k : ℚ)
def H2 : Prop := ∀ k : ℕ, 602 < k → k ≠ 603 → 9 * ∑ j ∈ Finset.range (3 * k / 5), ((2 ^ (4 * k - (j + 1)) % 5 ^ (j + 1) : ℕ) : ℚ) / 5 ^ (j + 1) ≤ 3 * (k : ℚ)
theorem main : H1 → H2 → OMA.R_oeis_a165722_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 603
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a165722_R1_H1_R1
