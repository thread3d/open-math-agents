import OMAReductions.R_oeis_a120275_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a120275_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 10 ^ 9 < n → 2 ∉ Nat.digits 3 ((2 ^ (n % (2 * 3 ^ 11)) - 1) % 3 ^ 12) → n = 1000000001 → 2 ∈ Nat.digits 3 (2 ^ n - 1)
def H2 : Prop := ∀ n : ℕ, 10 ^ 9 < n → 2 ∉ Nat.digits 3 ((2 ^ (n % (2 * 3 ^ 11)) - 1) % 3 ^ 12) → n ≠ 1000000001 → 2 ∈ Nat.digits 3 (2 ^ n - 1)
theorem main : H1 → H2 → OMA.R_oeis_a120275_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1000000001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a120275_R1_H2_R1
