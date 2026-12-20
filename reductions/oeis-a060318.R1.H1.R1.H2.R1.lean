import OMAReductions.R_oeis_a060318_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a060318_R1_H1_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, Odd n → 2 ≤ n → n ≠ 5 → n % 486 ∈ ([17, 67, 71, 103, 113, 131, 163, 167, 185, 271, 323, 361, 377, 445, 469, 481] : List ℕ) → n = 3 → 2 ∈ Nat.digits 3 (2 ^ n - 1)
def H2 : Prop := ∀ n : ℕ, Odd n → 2 ≤ n → n ≠ 5 → n % 486 ∈ ([17, 67, 71, 103, 113, 131, 163, 167, 185, 271, 323, 361, 377, 445, 469, 481] : List ℕ) → n ≠ 3 → 2 ∈ Nat.digits 3 (2 ^ n - 1)
theorem main : H1 → H2 → OMA.R_oeis_a060318_R1_H1_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 3
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_oeis_a060318_R1_H1_R1_H2_R1
