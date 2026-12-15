import OMAReductions.R_oeis_a369615_R2
import Mathlib

open OMA.S_oeis_a369615

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a369615_R2_H2_R1

def H1 : Prop := ∀ k : ℕ, 7000≤k → (3*2^(k%5040)+1).Coprime (2^5040-1) ∧ (6*2^(k%5040)+1).Coprime (2^5040-1) → k = 7000 → ¬ ((3*2^k+1).Prime ∧ (6*2^k+1).Prime)
def H2 : Prop := ∀ k : ℕ, 7000≤k → (3*2^(k%5040)+1).Coprime (2^5040-1) ∧ (6*2^(k%5040)+1).Coprime (2^5040-1) → k ≠ 7000 → ¬ ((3*2^k+1).Prime ∧ (6*2^k+1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a369615_R2.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 7000
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a369615_R2_H2_R1
