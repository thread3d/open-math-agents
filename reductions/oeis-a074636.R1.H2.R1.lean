import OMAReductions.R_oeis_a074636_R1
import Mathlib

open OMA.S_oeis_a074636

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a074636_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 300 < n → n = 301 → ∃ k : ℕ, 1 ≤ k ∧ b n k = 0
def H2 : Prop := ∀ n : ℕ, 300 < n → n ≠ 301 → ∃ k : ℕ, 1 ≤ k ∧ b n k = 0
theorem main : H1 → H2 → OMA.R_oeis_a074636_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 301
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a074636_R1_H2_R1
