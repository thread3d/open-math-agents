import OMAReductions.R_oeis_a354532_R1_H2_R1
import Mathlib

open OMA.S_oeis_a354532

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a354532_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, Odd k → 5 ∣ k → 15 ≤ k → (∀ q : ℕ, q.Prime → q ∣ 2 ^ (k + 1) + 29 → q ≤ 31) → k = 15 → k = 5
def H2 : Prop := ∀ k : ℕ, Odd k → 5 ∣ k → 15 ≤ k → (∀ q : ℕ, q.Prime → q ∣ 2 ^ (k + 1) + 29 → q ≤ 31) → k ≠ 15 → k = 5
theorem main : H1 → H2 → OMA.R_oeis_a354532_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : k = 15
  · exact hA k h1 h2 h3 h4 h
  · exact hB k h1 h2 h3 h4 h
end OMA.R_oeis_a354532_R1_H2_R1_H2_R1
