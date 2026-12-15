import OMAReductions.R_oeis_a290735_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a290735_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 7 ≤ k → k = 7 → (1 : ℚ) ≤ ∑ m ∈ Finset.range (Nat.sqrt (3 * k) + 1), PowerSeries.coeff (3 * k) (OMA.S_oeis_a290735.term m)
def H2 : Prop := ∀ k : ℕ, 7 ≤ k → k ≠ 7 → (1 : ℚ) ≤ ∑ m ∈ Finset.range (Nat.sqrt (3 * k) + 1), PowerSeries.coeff (3 * k) (OMA.S_oeis_a290735.term m)
theorem main : H1 → H2 → OMA.R_oeis_a290735_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 7
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a290735_R1_H1_R1
