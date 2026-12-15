import OMAReductions.R_oeis_a166678_R1
import Mathlib

open OMA.S_oeis_a166678 (P)

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a166678_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 18 < n → n = 19 → Nat.nth Nat.Prime (Nat.primeCounting (P n) + n - 1) ≤ P n + 1 + Nat.sqrt (4 * P n)
def H2 : Prop := ∀ n : ℕ, 18 < n → n ≠ 19 → Nat.nth Nat.Prime (Nat.primeCounting (P n) + n - 1) ≤ P n + 1 + Nat.sqrt (4 * P n)
theorem main : H1 → H2 → OMA.R_oeis_a166678_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 19
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a166678_R1_H2_R1
