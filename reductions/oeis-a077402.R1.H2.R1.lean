import OMAReductions.R_oeis_a077402_R1
import Mathlib

open OMA.S_oeis_a077402

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a077402_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 50 < k → k = 51 → ¬ isPalBase3 (Nat.iterate revAdd3 k 103)
def H2 : Prop := ∀ k : ℕ, 50 < k → k ≠ 51 → ¬ isPalBase3 (Nat.iterate revAdd3 k 103)
theorem main : H1 → H2 → OMA.R_oeis_a077402_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 51
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a077402_R1_H2_R1
