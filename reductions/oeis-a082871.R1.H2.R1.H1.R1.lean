import OMAReductions.R_oeis_a082871_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a082871_R1_H2_R1_H1_R1

def H1 : Prop := ∀ x : ℕ, 400 ≤ x → x = 400 → 2 ^ (x/2) ≤ ∏ p ∈ (Finset.Ioc (x/2) x).filter Nat.Prime, p
def H2 : Prop := ∀ x : ℕ, 400 ≤ x → x ≠ 400 → 2 ^ (x/2) ≤ ∏ p ∈ (Finset.Ioc (x/2) x).filter Nat.Prime, p
theorem main : H1 → H2 → OMA.R_oeis_a082871_R1_H2_R1.H1 := by
  intro hA hB x
  intro h1
  by_cases h : x = 400
  · exact hA x h1 h
  · exact hB x h1 h
end OMA.R_oeis_a082871_R1_H2_R1_H1_R1
