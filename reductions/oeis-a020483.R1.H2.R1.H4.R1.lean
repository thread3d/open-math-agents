import OMAReductions.R_oeis_a020483_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a020483_R1_H2_R1_H4_R1

def H1 : Prop := ∀ n : ℕ, 5500 < n → n = 5501 → ∃ p : ℕ, p.Prime ∧ (p + 2 * n).Prime
def H2 : Prop := ∀ n : ℕ, 5500 < n → n ≠ 5501 → ∃ p : ℕ, p.Prime ∧ (p + 2 * n).Prime
theorem main : H1 → H2 → OMA.R_oeis_a020483_R1_H2_R1.H4 := by
  intro hA hB n
  intro h1
  by_cases h : n = 5501
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a020483_R1_H2_R1_H4_R1
