import OMAReductions.R_oeis_a034293_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a034293_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 30000 < k → k = 30001 → 2 ∈ Nat.digits 10 (2 ^ k)
def H2 : Prop := ∀ k : ℕ, 30000 < k → k ≠ 30001 → 2 ∈ Nat.digits 10 (2 ^ k)
theorem main : H1 → H2 → OMA.R_oeis_a034293_R2.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 30001
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a034293_R2_H2_R1
