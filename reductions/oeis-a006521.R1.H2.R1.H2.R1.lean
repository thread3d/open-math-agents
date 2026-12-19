import OMAReductions.R_oeis_a006521_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a006521_R1_H2_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 4 ≤ k → k = 4 → ∀ B : ℕ, ∃ p : ℕ, B < p ∧ p.Prime ∧ ∃ m ∈ (∏ q ∈ (Finset.Icc 2 p).filter Nat.Prime, q ^ (((k - 1) ^ (q - 1) - 1).factorization q)).divisors, 0 < m ∧ (m : ℤ) ∣ (k : ℤ) ^ m - (1 - k) ∧ p ∣ m ∧ orderOf (k : ZMod m.minFac) = orderOf ((1 : ZMod m.minFac) - k)
def H2 : Prop := ∀ k : ℕ, 4 ≤ k → k ≠ 4 → ∀ B : ℕ, ∃ p : ℕ, B < p ∧ p.Prime ∧ ∃ m ∈ (∏ q ∈ (Finset.Icc 2 p).filter Nat.Prime, q ^ (((k - 1) ^ (q - 1) - 1).factorization q)).divisors, 0 < m ∧ (m : ℤ) ∣ (k : ℤ) ^ m - (1 - k) ∧ p ∣ m ∧ orderOf (k : ZMod m.minFac) = orderOf ((1 : ZMod m.minFac) - k)
theorem main : H1 → H2 → OMA.R_oeis_a006521_R1_H2_R1.H2 := by
  intro hA hB k
  intro h1
  by_cases h : k = 4
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a006521_R1_H2_R1_H2_R1
