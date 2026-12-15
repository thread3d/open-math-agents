import OMAReductions.R_oeis_a384955_R1_H2_R1
import Mathlib

open OMA.S_oeis_a384955

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a384955_R1_H2_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → 5 ∣ m → ¬2 ∣ m → 25 ≤ (Nat.digits 10 m).sum → ¬9 ∣ (Nat.digits 10 m).sum → m = 1 → a m ≠ 10^((a m).factorization 2)*m
def H2 : Prop := ∀ m : ℕ, 0 < m → 5 ∣ m → ¬2 ∣ m → 25 ≤ (Nat.digits 10 m).sum → ¬9 ∣ (Nat.digits 10 m).sum → m ≠ 1 → a m ≠ 10^((a m).factorization 2)*m
theorem main : H1 → H2 → OMA.R_oeis_a384955_R1_H2_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : m = 1
  · exact hA m h1 h2 h3 h4 h5 h
  · exact hB m h1 h2 h3 h4 h5 h
end OMA.R_oeis_a384955_R1_H2_R1_H1_R1
