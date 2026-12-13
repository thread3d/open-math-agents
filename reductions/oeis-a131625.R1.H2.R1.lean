import OMAReductions.R_oeis_a131625_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a131625_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 50000 < k → k = 50001 → 2 ∈ Nat.digits 10 (3 ^ k)
def H2 : Prop := ∀ k : ℕ, 50000 < k → k ≠ 50001 → 2 ∈ Nat.digits 10 (3 ^ k)
theorem main : H1 → H2 → OMA.R_oeis_a131625_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 50001
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a131625_R1_H2_R1
