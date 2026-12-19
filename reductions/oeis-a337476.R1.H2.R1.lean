import OMAReductions.R_oeis_a337476_R1
import Mathlib

open Finset Nat OMA.S_oeis_a337476
open scoped ArithmeticFunction

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a337476_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3 ≤ n → n = 3 → (∏ j ∈ Finset.range (Nat.primeCounting (Nat.nth Nat.Prime (A396829 n-1)/2)), (Nat.nth Nat.Prime (n-1+j) : ℚ)/((Nat.nth Nat.Prime (n-1+j) : ℚ)-1)) < 2
def H2 : Prop := ∀ n : ℕ, 3 ≤ n → n ≠ 3 → (∏ j ∈ Finset.range (Nat.primeCounting (Nat.nth Nat.Prime (A396829 n-1)/2)), (Nat.nth Nat.Prime (n-1+j) : ℚ)/((Nat.nth Nat.Prime (n-1+j) : ℚ)-1)) < 2
theorem main : H1 → H2 → OMA.R_oeis_a337476_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a337476_R1_H2_R1
