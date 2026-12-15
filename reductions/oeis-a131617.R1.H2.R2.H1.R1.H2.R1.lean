import OMAReductions.R_oeis_a131617_R1_H2_R2_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a131617_R1_H2_R2_H1_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 10 ^ 9 + 500000 < k → k ≤ 10 ^ 9 + 10 ^ 6 → k = 1000000501 → 5 ∈ Nat.digits 10 (3 ^ k % 10 ^ 146)
def H2 : Prop := ∀ k : ℕ, 10 ^ 9 + 500000 < k → k ≤ 10 ^ 9 + 10 ^ 6 → k ≠ 1000000501 → 5 ∈ Nat.digits 10 (3 ^ k % 10 ^ 146)
theorem main : H1 → H2 → OMA.R_oeis_a131617_R1_H2_R2_H1_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1000000501
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a131617_R1_H2_R2_H1_R1_H2_R1
