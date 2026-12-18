import OMAReductions.R_oeis_a273045_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a273045_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 100 < n → n = 101 → ¬ ((Nat.digits 10 (Nat.fib n)).reverse.Pairwise (· ≤ ·))
def H2 : Prop := ∀ n : ℕ, 100 < n → n ≠ 101 → ¬ ((Nat.digits 10 (Nat.fib n)).reverse.Pairwise (· ≤ ·))
theorem main : H1 → H2 → OMA.R_oeis_a273045_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 101
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a273045_R1_H2_R1_H2_R1
