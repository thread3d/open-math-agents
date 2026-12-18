import OMAReductions.R_oeis_a109132_R1_H2_R2
import Mathlib

open OMA.S_oeis_a109132

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a109132_R1_H2_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 78 ≤ n → n ≤ 700 → n = 78 → ¬ ((n.factorial + 1).Prime ∧ (n.factorial / 3 + 1).Prime)
def H2 : Prop := ∀ n : ℕ, 78 ≤ n → n ≤ 700 → n ≠ 78 → ¬ ((n.factorial + 1).Prime ∧ (n.factorial / 3 + 1).Prime)
theorem main : H1 → H2 → OMA.R_oeis_a109132_R1_H2_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 78
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a109132_R1_H2_R2_H1_R1
