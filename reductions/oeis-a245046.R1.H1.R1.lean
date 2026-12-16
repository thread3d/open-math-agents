import OMAReductions.R_oeis_a245046_R1
import Mathlib

open OMA.S_oeis_a245046

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a245046_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 1 ≤ n → n = 1 → {k : ℕ | (¬ ∃ m, Nat.fib m=k) ∧ ∃ i j : ℕ, i ≤ j ∧ Odd (j-i) ∧ Nat.fib i ≠ Nat.fib j ∧ k^2+(Nat.fib n)^2=Nat.fib i*Nat.fib j}.Finite
def H2 : Prop := ∀ n : ℕ, 1 ≤ n → n ≠ 1 → {k : ℕ | (¬ ∃ m, Nat.fib m=k) ∧ ∃ i j : ℕ, i ≤ j ∧ Odd (j-i) ∧ Nat.fib i ≠ Nat.fib j ∧ k^2+(Nat.fib n)^2=Nat.fib i*Nat.fib j}.Finite
theorem main : H1 → H2 → OMA.R_oeis_a245046_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a245046_R1_H1_R1
