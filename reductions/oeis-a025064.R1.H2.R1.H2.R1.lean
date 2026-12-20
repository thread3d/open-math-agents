import OMAReductions.R_oeis_a025064_R1_H2_R1
import Mathlib

open OMA.S_oeis_a025064

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a025064_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1848 < n → n % 2 = 0 → ¬ Representable n → n = 1850 → (n % 4 = 2 ∧ Squarefree n) ∨ ∃ q : ℕ, n = 4 * q ∧ q % 4 = 2 ∧ Squarefree q
def H2 : Prop := ∀ n : ℕ, 1848 < n → n % 2 = 0 → ¬ Representable n → n ≠ 1850 → (n % 4 = 2 ∧ Squarefree n) ∨ ∃ q : ℕ, n = 4 * q ∧ q % 4 = 2 ∧ Squarefree q
theorem main : H1 → H2 → OMA.R_oeis_a025064_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  by_cases h : n = 1850
  · exact hA n h1 h2 h3 h
  · exact hB n h1 h2 h3 h
end OMA.R_oeis_a025064_R1_H2_R1_H2_R1
