import OMAReductions.R_oeis_a223732_R1_H2_R2
import Mathlib

open OMA.S_oeis_a223732

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a223732_R1_H2_R2_H1_R1

def H1 : Prop := ∀ n : ℕ, 3000<n → n%3=0 → (n%5=0 ∨ n%5=2 ∨ n%5=3) → n = 3003 → ¬IsTerm n
def H2 : Prop := ∀ n : ℕ, 3000<n → n%3=0 → (n%5=0 ∨ n%5=2 ∨ n%5=3) → n ≠ 3003 → ¬IsTerm n
theorem main : H1 → H2 → OMA.R_oeis_a223732_R1_H2_R2.H1 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 3003
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a223732_R1_H2_R2_H1_R1
