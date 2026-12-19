import OMAReductions.R_oeis_a158361_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a158361_R2_H1_R1

def H1 : Prop := ∀ K : ℕ, 1 ≤ K → K = 1 → ((∑ k ∈ Finset.Icc 1 K, (4 * k ^ 2 - 1).divisors.card : ℕ) : ℝ) ≤ 4 * ((K : ℝ) * (∑ j ∈ Finset.Icc 1 (2 * K + 1).sqrt, (1 : ℝ) / j) ^ 2 + ((2 * K + 1).sqrt : ℝ) ^ 2)
def H2 : Prop := ∀ K : ℕ, 1 ≤ K → K ≠ 1 → ((∑ k ∈ Finset.Icc 1 K, (4 * k ^ 2 - 1).divisors.card : ℕ) : ℝ) ≤ 4 * ((K : ℝ) * (∑ j ∈ Finset.Icc 1 (2 * K + 1).sqrt, (1 : ℝ) / j) ^ 2 + ((2 * K + 1).sqrt : ℝ) ^ 2)
theorem main : H1 → H2 → OMA.R_oeis_a158361_R2.H1 := by
  intro hA hB K
  intro h1
  by_cases h : K = 1
  · exact hA K h1 h
  · exact hB K h1 h
end OMA.R_oeis_a158361_R2_H1_R1
