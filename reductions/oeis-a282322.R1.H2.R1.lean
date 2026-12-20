import OMAReductions.R_oeis_a282322_R1
import Mathlib

open OMA.S_oeis_a282322

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a282322_R1_H2_R1

def H1 : Prop := ∀ p : ℕ, p.Prime → 7 < p → p % 3 = 1 → (p % 5 = 2 ∨ p % 5 = 3) → ¬ (p-2).Prime → p = 13 → p ∈ Set.range a135508
def H2 : Prop := ∀ p : ℕ, p.Prime → 7 < p → p % 3 = 1 → (p % 5 = 2 ∨ p % 5 = 3) → ¬ (p-2).Prime → p ≠ 13 → p ∈ Set.range a135508
theorem main : H1 → H2 → OMA.R_oeis_a282322_R1.H2 := by
  intro hA hB p
  intro h1
  intro h2
  intro h3
  intro h4
  intro h5
  by_cases h : p = 13
  · exact hA p h1 h2 h3 h4 h5 h
  · exact hB p h1 h2 h3 h4 h5 h
end OMA.R_oeis_a282322_R1_H2_R1
