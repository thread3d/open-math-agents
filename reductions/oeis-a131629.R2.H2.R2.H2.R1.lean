import OMAReductions.R_oeis_a131629_R2_H2_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a131629_R2_H2_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 200000 < k → k = 200001 → 3 ∈ Nat.digits 10 (3 ^ k)
def H2 : Prop := ∀ k : ℕ, 200000 < k → k ≠ 200001 → 3 ∈ Nat.digits 10 (3 ^ k)
theorem main : H1 → H2 → OMA.R_oeis_a131629_R2_H2_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 200001
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a131629_R2_H2_R2_H2_R1
