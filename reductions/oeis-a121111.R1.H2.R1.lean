import OMAReductions.R_oeis_a121111_R1
import Mathlib

open OMA.S_oeis_a121111

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a121111_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 300 < n → 0 ∉ Nat.digits 10 n → (5 ∈ Nat.digits 10 n → ∀ d ∈ Nat.digits 10 n, ¬ 2 ∣ d) → n = 301 → dp^[11] n < 10
def H2 : Prop := ∀ n : ℕ, 300 < n → 0 ∉ Nat.digits 10 n → (5 ∈ Nat.digits 10 n → ∀ d ∈ Nat.digits 10 n, ¬ 2 ∣ d) → n ≠ 301 → dp^[11] n < 10
theorem main : H1 → H2 → OMA.R_oeis_a121111_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 301
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a121111_R1_H2_R1
