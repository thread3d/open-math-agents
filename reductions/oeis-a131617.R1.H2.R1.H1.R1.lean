import OMAReductions.R_oeis_a131617_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a131617_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 10 ^ 9 < k → k % 100 ∈ ([8, 33, 34, 55, 56, 57, 66, 67, 71] : List ℕ) → k = 1000000001 → 5 ∈ Nat.digits 10 (3 ^ k)
def H2 : Prop := ∀ k : ℕ, 10 ^ 9 < k → k % 100 ∈ ([8, 33, 34, 55, 56, 57, 66, 67, 71] : List ℕ) → k ≠ 1000000001 → 5 ∈ Nat.digits 10 (3 ^ k)
theorem main : H1 → H2 → OMA.R_oeis_a131617_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 1000000001
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a131617_R1_H2_R1_H1_R1
