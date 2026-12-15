import OMAReductions.R_oeis_a067182_R1_H1_R1
import Mathlib

open OMA.S_oeis_a067182

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a067182_R1_H1_R1_H1_R1

def H1 : Prop := ∀ r : ℕ, r < 300 → 256 ≤ r → Nat.fib r % 100 < 50 → r = 256 → digitSum (Nat.fib r / 100) + Nat.fib r % 10 + Nat.fib r % 100 / 10 ≤ r + 92
def H2 : Prop := ∀ r : ℕ, r < 300 → 256 ≤ r → Nat.fib r % 100 < 50 → r ≠ 256 → digitSum (Nat.fib r / 100) + Nat.fib r % 10 + Nat.fib r % 100 / 10 ≤ r + 92
theorem main : H1 → H2 → OMA.R_oeis_a067182_R1_H1_R1.H1 := by
  intro hA hB r
  intro h1
  intro h2
  intro h3
  by_cases h : r = 256
  · exact hA r h1 h2 h3 h
  · exact hB r h1 h2 h3 h
end OMA.R_oeis_a067182_R1_H1_R1_H1_R1
