import OMAReductions.R_oeis_a069003_R2_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a069003_R2_H1_R1_H4_R1

def H1 : Prop := ∀ n : ℕ, 1600 < n → n = 1601 → ∃ d : ℕ, Nat.Prime (n ^ 2 + d ^ 2)
def H2 : Prop := ∀ n : ℕ, 1600 < n → n ≠ 1601 → ∃ d : ℕ, Nat.Prime (n ^ 2 + d ^ 2)
theorem main : H1 → H2 → OMA.R_oeis_a069003_R2_H1_R1.H4 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1601
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a069003_R2_H1_R1_H4_R1
